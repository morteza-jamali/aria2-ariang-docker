#!/bin/bash -eu

set -e

# 1. Navigate to home directory
cd ~

# 2. Create the virtual environment if it doesn't already exist
if [ ! -d ".glances" ]; then
    echo "[+] Creating virtual environment in ~/.glances..."
    python3 -m venv .glances
else
    echo "[*] Virtual environment ~/.glances already exists."
fi

# 3. Upgrade pip and install glances with all dependencies
echo "[+] Installing / upgrading glances[all]..."
~/.glances/bin/pip install "glances[all]"
