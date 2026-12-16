#!/usr/bin/env bash
# Guard: wherever .node-version does not apply, output and exit codes are byte-identical to stock nvm v0.42.0.
# Baseline: checks/stock-guard.txt, recorded from stock with `guard.sh record`.
. "$(dirname "$0")/env.sh"
BASE="$(cd "$(dirname "$0")" && pwd)/stock-guard.txt"
mkdir -p "$W/plain" "$W/up/deep" "$W/pkg"; echo '{"engines":{"node":"22"}}' > "$W/pkg/package.json"
folder nvmrc .nvmrc '20.19.1\n'
folder both .nvmrc '20.19.1\n'; folder both .node-version '22.11.0\n'
folder up .nvmrc '20\n'; folder up/deep .node-version '22.11.0\n'   # an .nvmrc further up still wins
folder badrc .nvmrc 'a b c\n'; folder badrc .node-version '22.11.0\n'
folder emptyrc .nvmrc ''; folder emptyrc .node-version '22.11.0\n'
folder named .node-version '22.11.0\n'                               # a version given by hand ignores the file
out() {
  for s in bash $(command -v zsh >/dev/null && echo zsh); do
    for d in plain nvmrc both up up/deep badrc emptyrc pkg; do
      for c in 'nvm use' 'nvm use --silent' 'nvm which' 'nvm exec sh -c "node --version"' 'nvm run --version' 'nvm use 18' 'nvm current' 'nvm ls --no-colors' 'nvm version' 'nvm use 99'; do
        echo "### $s $d: $c"; in_dir "$s" "$W/$d" "$c; echo \"rc=\$? \$(nvm current)\""
      done
      echo "### $s $d: new terminal"; USE=' ' in_dir "$s" "$W/$d" 'nvm current'
    done
    for c in 'nvm use 18' 'nvm which 20' 'nvm exec 18 sh -c "node --version"' 'nvm run 20 --version' 'nvm ls --no-colors' 'nvm alias --no-colors'; do echo "### $s named: $c"; in_dir "$s" "$W/named" "$c; echo rc=\$?"; done
  done | sed -e "s#$T#<T>#g" -e "s/nvm.sh: line [0-9]*:/nvm.sh:/"
}
if [ "${1:-}" = record ]; then out > "$BASE"; echo "recorded $(grep -c '^###' "$BASE") runs"; exit 0; fi
out > "$T/now"; if diff "$BASE" "$T/now" > "$T/diff"; then echo "$(grep -c '^###' "$BASE") runs identical to stock"; else head -40 "$T/diff"; exit 1; fi
