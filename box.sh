#!/usr/bin/env bash
# box.sh seal OUT FILE...   |   box.sh open IN DIR      (key: env BUNDLE_KEY)
set -euo pipefail
O=(-aes-256-cbc -pbkdf2 -iter 200000 -pass env:BUNDLE_KEY)
case "$1" in
  seal) out="$2"; shift 2; tar -czf - "$@" | openssl enc -salt "${O[@]}" -out "$out" ;;
  open) openssl enc -d "${O[@]}" -in "$2" | tar -xzf - -C "$3" ;;
esac
