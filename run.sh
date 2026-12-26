#!/bin/sh
set -eu

ROOT=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)

if ! command -v javac >/dev/null 2>&1 || ! command -v java >/dev/null 2>&1; then
  echo "Java 11 or newer is required." >&2
  exit 1
fi

cd "$ROOT/java"
javac TakoyakiOrderingSystem.java
exec java TakoyakiOrderingSystem
