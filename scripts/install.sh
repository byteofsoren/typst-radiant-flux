#!/usr/bin/env bash
set -euo pipefail

# Detect data directory
if [[ "$OSTYPE" == "linux-gnu"* ]]; then
  DATA_DIR="${XDG_DATA_HOME:-$HOME/.local/share}"
elif [[ "$OSTYPE" == "darwin"* ]]; then
  DATA_DIR="$HOME/Library/Application Support"
else
  DATA_DIR="${APPDATA}"
fi

# Read name and version from typst.toml (simple approach)
NAME=$(grep -E '^name\s*=' typst.toml | sed -E 's/.*"([^"]+)".*/\1/')
VERSION=$(grep -E '^version\s*=' typst.toml | sed -E 's/.*"([^"]+)".*/\1/')

TARGET="$DATA_DIR/typst/packages/local/$NAME/$VERSION"

echo "Installing $NAME:$VERSION to $TARGET"
mkdir -p "$TARGET"

# Copy only the package files (exclude tests and scripts)
rsync -av --exclude='tests' --exclude='scripts' --exclude='.git' \
  . "$TARGET/"

echo "Done. You can now import with:"
echo "  #import \"@local/$NAME:$VERSION\": *"
