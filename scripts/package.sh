#!/usr/bin/env bash
set -euo pipefail

DIST_DIR="dist"
mkdir -p "$DIST_DIR"

echo "==> Installing dependencies ..."
npm ci

echo "==> Packaging ..."
npx @vscode/vsce package --out "$DIST_DIR/"

echo "==> Done."
find "$DIST_DIR" -name '*.vsix' -exec ls -lh {} +
