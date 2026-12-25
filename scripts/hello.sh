#!/usr/bin/env bash
# ^ the "shebang": run this file with bash
set -euo pipefail
# ^ safety: stop on errors (-e), on unset variables (-u), and on failures inside pipes

NAME="${1:-world}"          # $1 = first argument; default to "world"

if [ "$NAME" = "teacher" ]; then
  echo "Hey teacher 👋"
else
  echo "Hello, $NAME"
fi

for page in index about projects; do
  echo "checking $page"
done
