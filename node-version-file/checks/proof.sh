#!/usr/bin/env bash
# Proof: nvm picks the version from .node-version when there is no .nvmrc.
. "$(dirname "$0")/env.sh"
n=0; bad=0
want() { n=$((n+1)); case "$2" in *"$3"*) ;; *) bad=$((bad+1)); printf 'FAIL %s\n  wanted: %s\n  got: %s\n' "$1" "$3" "$2";; esac; }
lacks() { n=$((n+1)); case "$2" in *"$3"*) bad=$((bad+1)); printf 'FAIL %s\n  must not contain: %s\n  got: %s\n' "$1" "$3" "$2";; esac; }
folder exact .node-version '22.11.0\n'
folder v     .node-version 'v22.11.0'
folder minor .node-version '22.11\n'
folder major .node-version '22\n'
folder crlf  .node-version '20.19.1\r\n'
folder bom   .node-version '\357\273\27720.19.1\n'
folder space .node-version '\n  20.19.1  \n\n'
mkdir -p "$W/exact/a/b c"
folder missing .node-version '16.0.0\n'
folder alias .node-version 'lts/*\n'
folder two   .node-version '22.11.0\n20.19.1\n'
folder text  .node-version 'secret-token-abc\n'
folder empty .node-version ''
folder hostile .node-version '22.11.0; touch "$HOME/pwned"\n'
mkdir -p "$W/link"; echo 'secret-token-abc' > "$T/home/secret"; ln -s "$T/home/secret" "$W/link/.node-version"
for s in $SHELLS; do
  for LOC in C en_US.UTF-8; do
    for c in exact:v22.11.0 v:v22.11.0 minor:v22.11.0 major:v22.12.0 crlf:v20.19.1 bom:v20.19.1 space:v20.19.1 "exact/a/b c:v22.11.0"; do
      d="${c%:*}"; v="${c##*:}"
      want "$s $LOC use in $d" "$(in_dir "$s" "$W/$d" 'nvm use && echo "now=$(nvm current)"')" "now=$v"
    done
  done
  LOC=C
  want  "$s says where it came from" "$(in_dir "$s" "$W/exact/a/b c" 'nvm use')" "Found '$W/exact/.node-version' with version <22.11.0>"
  want  "$s which" "$(in_dir "$s" "$W/major" 'nvm which')" "v22.12.0/bin/node"
  want  "$s exec"  "$(in_dir "$s" "$W/exact" 'nvm exec sh -c "node --version"')" "v22.11.0"
  want  "$s run"   "$(in_dir "$s" "$W/exact" 'nvm run --version')" "v22.11.0"
  lacks "$s --silent is quiet" "$(in_dir "$s" "$W/exact" 'nvm use --silent')" "Found"
  want  "$s not installed" "$(in_dir "$s" "$W/missing" 'nvm use; echo "rc=$?"')" "is not yet installed"
  for d in alias two text empty hostile link; do
    o="$(in_dir "$s" "$W/$d" 'nvm use; echo "rc=$? now=$(nvm current)"')"
    want  "$s $d is refused" "$o" "invalid .node-version!"
    lacks "$s $d does not succeed" "$o" "rc=0"
    lacks "$s $d shows no content" "$o" "secret-token"
  done
  # a new terminal uses the default alias first, as with .nvmrc; without one, the project's file decides
  want "$s new terminal, default alias" "$(USE=' ' in_dir "$s" "$W/exact" 'nvm current')" "v18.20.4"
  mv "$T/nvm/alias/default" "$T/default"
  want "$s new terminal in the project" "$(USE=' ' in_dir "$s" "$W/exact" 'nvm current')" "v22.11.0"
  mv "$T/default" "$T/nvm/alias/default"
  lacks "$s nothing left after unload" "$(in_dir "$s" "$W/exact" 'nvm unload; type nvm_find_node_version_file nvm_process_node_version_file')" "is a"
done
n=$((n+1)); [ ! -e "$T/home/pwned" ] || { bad=$((bad+1)); echo "FAIL file content was executed"; }
echo "$((n-bad)) of $n passed in:$SHELLS"; [ "$bad" = 0 ]
