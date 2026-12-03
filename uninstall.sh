#!/bin/bash
# Uninstall script for clod

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
INSTALL_DIR="$HOME/.local/bin"

echo "Uninstalling clod..."

# Remove the 'clod' symlink left by installs from before the rename
if [ -L "$INSTALL_DIR/clod" ]; then
    echo "Removing clod symlink..."
    rm "$INSTALL_DIR/clod"
fi

# Uninstall uv tool
echo "Removing uv tool installation..."
uv tool uninstall clod 2>/dev/null || echo "clod not installed as uv tool"
uv tool uninstall claude-yelp 2>/dev/null || true

# Remove local virtual environment if exists
if [ -d "$SCRIPT_DIR/.venv" ]; then
    echo "Removing local virtual environment: $SCRIPT_DIR/.venv"
    rm -rf "$SCRIPT_DIR/.venv"
fi

echo ""
echo "Uninstall complete!"
echo "Project files remain in: $SCRIPT_DIR"
echo "To reinstall, run: ./install.sh"
