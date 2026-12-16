# Shared setup for the node-version checks. Sourced, never executed.
# A throwaway NVM_DIR with fake installed versions (stub node scripts): nothing is downloaded, the real ~/.nvm is never read.
set -u
APP="${APP:-$PWD}"
[ -f "$APP/nvm.sh" ] || { echo "run from the nvm checkout (no nvm.sh in $APP)" >&2; exit 2; }
T="$(mktemp -d "${TMPDIR:-/tmp}/node-version-check.XXXXXX")"; T="$(cd "$T" && pwd -P)"
trap 'rm -rf "$T"' EXIT
W="$T/w"; mkdir -p "$W" "$T/home" "$T/nvm/alias" "$T/nvm/versions/node"
for v in v18.20.4 v20.19.1 v22.11.0 v22.12.0; do
  mkdir -p "$T/nvm/versions/node/$v/bin"
  printf '#!/bin/sh\necho %s\n' "$v" > "$T/nvm/versions/node/$v/bin/node"
  chmod +x "$T/nvm/versions/node/$v/bin/node"
done
cp "$APP/nvm.sh" "$APP/nvm-exec" "$T/nvm/"   # the layout of a real install
echo 18.20.4 > "$T/nvm/alias/default"
SHELLS=""; for s in bash zsh dash; do command -v "$s" >/dev/null 2>&1 && SHELLS="$SHELLS $s"; done

# in_dir <shell> <dir> <commands>: source nvm and run the commands there, in a clean environment
in_dir() { ( cd "$2" && env -i HOME="$T/home" TMPDIR="$T" TMPPREFIX="$T/zsh" PATH="/usr/bin:/bin" LC_ALL="${LOC:-C}" NVM_DIR="$T/nvm" "$1" -c ". \"\$NVM_DIR/nvm.sh\" ${USE:---no-use}; $3" 2>&1 ); }
# folder <name> <file> <content as printf format>
folder() { mkdir -p "$W/$1"; printf "$3" > "$W/$1/$2"; }
