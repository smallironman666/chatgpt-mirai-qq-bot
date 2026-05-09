#!/bin/bash
set -euo pipefail

# Only run setup in Claude Code on the web environment
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

cd "$CLAUDE_PROJECT_DIR"

echo "Upgrading pip, setuptools, and wheel..."
pip install --no-input --upgrade --ignore-installed pip setuptools wheel

echo "Installing Python dependencies from requirements.txt..."
# --ignore-installed avoids conflicts with Debian-managed system packages
# that lack RECORD files (e.g. blinker) and cannot be cleanly uninstalled.
pip install --no-input --ignore-installed -r requirements.txt

echo "Dependencies installed successfully."
