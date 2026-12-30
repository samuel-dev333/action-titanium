#!/usr/bin/env bash
set -euo pipefail

EXPECTED_VERSION="${1:?Pass the expected Titanium Action version}"
ACTION_FILE="action.yml"
README_FILE="README.md"

test -s "$ACTION_FILE"
test -s "$README_FILE"
grep -Fqx "name: Titanium Build $EXPECTED_VERSION" "$ACTION_FILE"
grep -Fq '  using: composite' "$ACTION_FILE"
grep -Fq '  llvm-dir:' "$ACTION_FILE"
grep -Fq '  compiler-path:' "$ACTION_FILE"
grep -Fq '  action-version:' "$ACTION_FILE"
grep -Fq 'value: ${{ steps.build.outputs.action-version }}' "$ACTION_FILE"
grep -Fq 'cmake --build' "$ACTION_FILE"
grep -Fq 'ctest --test-dir' "$ACTION_FILE"
grep -Fq 'LLVMConfig.cmake' "$ACTION_FILE"
grep -Fq "ACTION_VERSION: \"$EXPECTED_VERSION\"" "$ACTION_FILE"
grep -Fq 'echo "action-version=$ACTION_VERSION" >> "$GITHUB_OUTPUT"' "$ACTION_FILE"
grep -Fq '"$COMPILER_PATH" targets' "$ACTION_FILE"
grep -Fq 'android-arm64 -> aarch64-linux-android21' "$ACTION_FILE"
grep -Fq 'android-armv7 -> armv7a-linux-androideabi21' "$ACTION_FILE"
grep -Fq 'Android/Termux' "$README_FILE"
grep -Fq "$EXPECTED_VERSION" "$README_FILE"

echo "Titanium Action $EXPECTED_VERSION metadata and required command checks passed."
