#!/bin/sh
set -eu

ROOT=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
for file in web/index.html web/styles.css web/script.js; do
  if [ ! -f "$ROOT/$file" ]; then
    echo "Missing required web file: $file" >&2
    exit 1
  fi
done

echo "Web app files are present. Run: cd web && python3 -m http.server 8000"
