#!/bin/sh
# Determinism check: run main.py twice into two fresh output dirs and
# require byte-identical entry.txt files.
set -e
cd "$(dirname "$0")"
rm -rf /tmp/det-a /tmp/det-b
mkdir -p /tmp/det-a /tmp/det-b
MAKEFUN_OUTPUT_DIR=/tmp/det-a python3 main.py
MAKEFUN_OUTPUT_DIR=/tmp/det-b python3 main.py
cmp /tmp/det-a/entry.txt /tmp/det-b/entry.txt
cmp /tmp/det-a/entry.txt entry.txt
echo "determinism: PASS"
