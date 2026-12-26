#!/usr/bin/env bash
# Usage: list-repos.sh MAX_DEPTH ROOT...
set -euo pipefail

depth="$1"
shift

for root in "$@"; do
  [ -d "$root" ] || continue
  find "$root" -mindepth 1 -maxdepth "$depth" -name .git -prune -print
done | sed 's|/\.git$||' | sort
