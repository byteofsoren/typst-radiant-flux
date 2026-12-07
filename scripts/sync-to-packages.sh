#!/usr/bin/env bash
set -euo pipefail

# Usage:
#   ./scripts/sync-to-packages.sh /path/to/typst_packages
#
# The script reads name and version from typst.toml in the current
# repository root and copies the package files into:
#   <target>/packages/preview/<name>/<version>/

if [[ $# -lt 1 ]]; then
  echo "Usage: $0 <path-to-typst_packages>"
  exit 1
fi

TARGET_ROOT="$(realpath "$1")"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PKG_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

# --- Read name and version from typst.toml ---
read_toml() {
  local key="$1"
  grep -E "^${key}\\s*=" "$PKG_ROOT/typst.toml" |
    head -n1 |
    sed -E 's/.*=\s*"([^"]+)".*/\1/'
}

NAME="$(read_toml name)"
VERSION="$(read_toml version)"

if [[ -z "$NAME" || -z "$VERSION" ]]; then
  echo "Error: could not read name or version from typst.toml"
  exit 1
fi

DEST="$TARGET_ROOT/packages/preview/$NAME/$VERSION"

echo "Package:  $NAME:$VERSION"
echo "Source:   $PKG_ROOT"
echo "Target:   $DEST"
echo

# Create destination
mkdir -p "$DEST"

# Sync, excluding development-only directories and files
rsync -av --delete \
  --exclude='.git/' \
  --exclude='tests/' \
  --exclude='scripts/' \
  --exclude='.github/' \
  --exclude='Justfile' \
  --exclude='.typstignore' \
  "$PKG_ROOT/" "$DEST/"

echo
echo "Sync complete."
echo "Next steps in $TARGET_ROOT:"
echo "  git add packages/preview/$NAME/$VERSION"
echo "  git commit -m \"$NAME:$VERSION\""
echo "  git push"
