#!/bin/sh
set -eu

ROOT=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
BUILD_DIR=$(mktemp -d)
trap 'rm -rf "$BUILD_DIR"' EXIT HUP INT TERM

javac -d "$BUILD_DIR" "$ROOT/java/TakoyakiOrderingSystem.java"
output=$(
  java -cp "$BUILD_DIR" TakoyakiOrderingSystem <<'EOF'

N
1
3
1
2
17
2
1
51
50
17
1
1
1
2
17
2
1
0
19
20
EOF
)

printf '%s\n' "$output" | grep -Eq '5x Original Takoyaki.*Php 50.00 each = Php 250.00'
printf '%s\n' "$output" | grep -Eq 'Please enter a number between 0 and 50'
printf '%s\n' "$output" | grep -Eq '50x Original Takoyaki.*Php 50.00 each = Php 2500.00'
printf '%s\n' "$output" | grep -Fq 'Item removed from order.'
printf '%s\n' "$output" | grep -Eq 'Original Takoyaki[[:space:]]+: 50 \(IN STOCK\)'
echo "Java order totals and stock checks passed."
