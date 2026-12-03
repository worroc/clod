#!/bin/bash
# Install script for clod

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
INSTALL_DIR="$HOME/.local/bin"

echo "Installing clod..."

# Check if uv is installed
if ! command -v uv &> /dev/null; then
    echo "Error: uv is not installed. Please install uv first:"
    echo "  curl -LsSf https://astral.sh/uv/install.sh | sh"
    exit 1
fi

# Remove the install from before the rename: the claude-yelp tool and its 'clod' symlink
if [ -L "$INSTALL_DIR/clod" ]; then
    rm "$INSTALL_DIR/clod"
fi
uv tool uninstall claude-yelp 2>/dev/null || true

# Install as uv tool from local path
echo "Clearing uv cache..."
uv cache clean
echo "Installing as uv tool..."
uv tool install --force "$SCRIPT_DIR"

echo ""
echo "Installation complete!"
echo "Run 'clod' to start the session manager."
echo "Run 'clod --help' for options."
echo ""
echo "Note: Make sure ~/.local/bin is in your PATH"
