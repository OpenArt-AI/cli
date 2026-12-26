#!/bin/sh
# Run from the repository root with sh tests/options.sh.
set -eu
reject() {
  option="$1"
  shift
  if output=$(sh install.sh "$@" --help 2>&1); then
    echo "unexpected success for $*" >&2
    exit 1
  fi
  [ "$output" = "error: $option needs a value" ] || { echo "$output" >&2; exit 1; }
}

for option in --prefix --version; do
  reject "$option" "$option" ""
  reject "$option" "$option="
  reject "$option" "$option" --no-verify
done
sh install.sh --prefix "/tmp/example dir" --version v0.1.0 --help >/dev/null
sh install.sh --prefix=./example --version=0.1.0 --help >/dev/null
