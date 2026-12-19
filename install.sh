#!/bin/sh
# Install the weather command for the current user.
set -eu
src=$(CDPATH= cd -- "$(dirname "$0")" && pwd)
dest="${HOME}/.local/bin"
mkdir -p "$dest"
install -m 755 "$src/weather" "$dest/weather"
echo "Installed $dest/weather"
echo "Add $dest to PATH if weather is not found."
