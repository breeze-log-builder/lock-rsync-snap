#!/usr/bin/env sh
set -eu
quiet=0
[ "${1:-}" = "-q" ] && quiet=1 && shift
glob="${1:-./*lock*}"
count=0
for f in $glob; do
  [ -e "$f" ] && count=$((count + 1))
done
[ "$quiet" -eq 0 ] && printf '{"matched":%d}\n' "$count"