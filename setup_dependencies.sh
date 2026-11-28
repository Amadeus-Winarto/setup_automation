#!/bin/bash -eu

# Install pipx

echo "Installing pipx"
if [[ "$(uname)" == "Darwin" ]]; then
    if ! command -v brew >/dev/null; then
        echo "Homebrew is required on macOS. Install it from https://brew.sh and rerun." >&2
        exit 1
    fi
    brew install pipx
else
    sudo apt update
    sudo apt install pipx
fi
pipx ensurepath


# Install ansible
echo "Installing ansible"
pipx install --include-deps ansible

echo "Done!"
