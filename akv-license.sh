#!/usr/bin/env bash
set -eu
[ "$#" = 2 ] || { echo 'Usage: bash akv-license.sh HUB TARGET' >&2; exit 2; }
src="${1:?}/LICENSE"
target=$(cd "${2:?}" && pwd -P)
[ -f "$src" ] && [ -s "$src" ] && [ ! -L "$src" ] || { echo 'Missing upstream LICENSE' >&2; exit 1; }
[ "$(git -C "$target" rev-parse --is-inside-work-tree)" = true ] && [ -z "$(git -C "$target" rev-parse --show-prefix)" ] || { echo 'Expected project root' >&2; exit 1; }
dest="$target/LICENSE-AI-CODING-WORKFLOW.txt"
if [ -L "$dest" ] || { [ -e "$dest" ] && [ ! -f "$dest" ]; }; then
  echo 'Unsafe license destination' >&2
  exit 1
fi
if [ ! -e "$dest" ]; then
  (set -C; cat "$src" > "$dest")
fi
cmp -s "$src" "$dest" || { echo 'License differs. Review before continuing.' >&2; exit 1; }
printf 'PASS %s\n' "$dest"
