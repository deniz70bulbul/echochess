#!/usr/bin/env bash
set -euo pipefail
mkdir -p bin
if [ -x bin/stockfish ]; then
  exit 0
fi

url="https://github.com/official-stockfish/Stockfish/releases/download/sf_19/stockfish-linux-x86-64-universal.tar.gz"
curl -fL --retry 3 "$url" -o /tmp/stockfish.tar.gz
mkdir -p /tmp/stockfish-extract
tar -xzf /tmp/stockfish.tar.gz -C /tmp/stockfish-extract
found=$(find /tmp/stockfish-extract -type f \( -name 'stockfish' -o -name 'stockfish-*' \) ! -name '*.tar*' ! -name '*.gz' | head -n 1)
test -n "${found:-}"
cp "$found" bin/stockfish
chmod +x bin/stockfish
