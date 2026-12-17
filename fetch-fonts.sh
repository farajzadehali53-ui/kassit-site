#!/bin/sh
# Downloads the four Vazirmatn WOFF2 files (SIL OFL 1.1) from the official repository
# into public/ before deploy. Fails the build if a file is missing or is not a WOFF2.
set -eu
BASE="https://github.com/rastikerdar/vazirmatn/raw/master/fonts/webfonts"
mkdir -p public
for name in Regular SemiBold Bold ExtraBold; do
  file="public/Vazirmatn-$name.woff2"
  curl -fsSL --retry 3 --max-time 90 -o "$file" "$BASE/Vazirmatn-$name.woff2"
  magic=$(head -c 4 "$file")
  if [ "$magic" != "wOF2" ]; then echo "ERROR: $file is not a WOFF2 file" >&2; exit 1; fi
  echo "ok $file $(wc -c < "$file") bytes"
done
