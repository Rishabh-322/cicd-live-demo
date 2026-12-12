#!/usr/bin/env bash
set -euo pipefail

url="${1:-http://127.0.0.1:8080}"
response=$(mktemp)
trap 'rm -f "$response"' EXIT

# Fail on HTTP errors; allow a few seconds for the server to start.
curl --retry 10 --retry-connrefused --retry-delay 1 --max-time 10 -fsS "$url/" -o "$response"
echo "PASS: website responds successfully"

grep -Fq 'Welcome to our DevOps application!' "$response"
echo "PASS: expected welcome message is present"

cmp "$response" site/index.html
echo "PASS: served page matches the source file"
