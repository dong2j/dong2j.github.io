#!/bin/sh
# Rebuild the site: src/*.jemdoc -> *.html in the repo root.
# Usage: scripts/build.sh               (all pages)
#        scripts/build.sh papers vita   (only these pages)
set -e
cd "$(dirname "$0")/../src"
if [ $# -eq 0 ]; then set -- *.jemdoc; fi
for p in "$@"; do
  p=$(basename "$p" .jemdoc)
  python3 -W ignore ../scripts/jemdoc.py -o "../$p.html" "$p.jemdoc"
  echo "built $p.html"
done
