#!/bin/bash

# Installer for media_sorter.sh and its man page

# Default install paths
BIN_DIR="/usr/local/bin"
MAN_DIR="/usr/local/share/man/man1"

# Files to install
SCRIPT_NAME="media_sorter.sh"
MANPAGE_NAME="media_sorter.1"

# Check for root privileges
if [[ $EUID -ne 0 ]]; then
  echo "Please run this script as root (e.g., with sudo)."
  exit 1
fi

# Check if files exist
if [[! -f "$SCRIPT_NAME" ]]; then
  echo "Bash script '$SCRIPT_NAME' not found in current directory."
  exit 1
fi

if [[! -f "$MANPAGE_NAME" ]]; then
  echo "Man page '$MANPAGE_NAME' not found in current directory."
  exit 1
fi

# Install script
echo "Installing '$SCRIPT_NAME' to $BIN_DIR..."
install -m 755 "$SCRIPT_NAME" "$BIN_DIR/media_sorter"

# Install man page
echo "Installing man page to $MAN_DIR..."
install -m 644 "$MANPAGE_NAME" "$MAN_DIR/media_sorter.1"
gzip -f "$MAN_DIR/media_sorter.1"

# Update man database
echo "Updating man page index..."
mandb

echo "Installation complete!"
echo "You can now run: media_sorter"
echo "View help with: man media_sorter"
