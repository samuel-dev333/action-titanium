#!/usr/bin/env bash
set -euo pipefail

ACTION_FILE="action.yml"
README_FILE="README.md"

test -s "$ACTION_FILE"
test -s "$README_FILE"
grep -q '^name: Titanium Build$' "$ACTION_FILE"
grep -q '^  using: composite
grep -q '^  llvm-dir:$' "$ACTION_FILE"
grep -q '^  compiler-path:$' "$ACTION_FILE"
grep -q 'cmake --build' "$ACTION_FILE"
grep -q 'ctest --test-dir' "$ACTION_FILE"
grep -q 'LLVMConfig.cmake' "$ACTION_FILE"
echo "Titanium composite action metadata checks passed."
 "$ACTION_FILE"
grep -q '^  llvm-dir:$' "$ACTION_FILE"
grep -q '^  compiler-path:$' "$ACTION_FILE"
grep -q 'cmake --build' "$ACTION_FILE"
grep -q 'ctest --test-dir' "$ACTION_FILE"
grep -q 'LLVMConfig.cmake' "$ACTION_FILE"
echo "Titanium composite action metadata checks passed."
