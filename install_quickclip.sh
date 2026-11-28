#!/bin/bash

# ==========================================
# QuickClip - Kali Linux Automatic Installer
# ==========================================

set -Eeuo pipefail

PROJECT_ZIP="QuickClip_Kali_Linux.zip"
INSTALL_DIR="$HOME/QuickClipApp"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TEMP_DIR="$(mktemp -d)"

cleanup() {
    rm -rf "$TEMP_DIR"
}

trap cleanup EXIT

echo
echo "=========================================="
echo "       QuickClip Installation"
echo "=========================================="
echo

# Check required ZIP
if [[ ! -f "$SCRIPT_DIR/$PROJECT_ZIP" ]]; then
    echo "[ERROR] $PROJECT_ZIP was not found."
    echo "Make sure the ZIP and installer are in the same directory."
    exit 1
fi

# Check X11
if [[ "${XDG_SESSION_TYPE:-}" != "x11" ]]; then
    echo "[WARNING] QuickClip is designed for X11."
    echo "Detected session: ${XDG_SESSION_TYPE:-unknown}"
    read -r -p "Continue anyway? (y/n): " answer

    if [[ ! "$answer" =~ ^[Yy]$ ]]; then
        exit 1
    fi
fi

# Install system dependencies
echo "[1/6] Installing system dependencies..."

sudo apt update

sudo apt install -y 
    python3 
    python3-pip 
    python3-venv 
    unzip 
    xclip 
    xdotool

# Extract ZIP
echo
echo "[2/6] Extracting QuickClip..."

unzip -q "$SCRIPT_DIR/$PROJECT_ZIP" -d "$TEMP_DIR"

# Find actual project directory
PROJECT_DIR=""

if [[ -f "$TEMP_DIR/main.py" && -f "$TEMP_DIR/requirements.txt" ]]; then
    PROJECT_DIR="$TEMP_DIR"
else
    while IFS= read -r -d '' file; do
        candidate="$(dirname "$file")"

        if [[ -f "$candidate/requirements.txt" ]]; then
            PROJECT_DIR="$candidate"
            break
        fi
    done < <(find "$TEMP_DIR" -maxdepth 5 -type f -name main.py -print0)
fi

if [[ -z "$PROJECT_DIR" ]]; then
    echo "[ERROR] Could not locate main.py and requirements.txt in ZIP."
    exit 1
fi

# Create installation directory
echo
echo "[3/6] Preparing installation directory..."

mkdir -p "$INSTALL_DIR"

# Copy project files
cp -a "$PROJECT_DIR"/. "$INSTALL_DIR"/

cd "$INSTALL_DIR"

# Create virtual environment
echo
echo "[4/6] Creating Python virtual environment..."

if [[ ! -d ".venv" ]]; then
    python3 -m venv .venv
fi

# Install Python dependencies
echo
echo "[5/6] Installing Python dependencies..."

.venv/bin/python -m pip install --upgrade pip
.venv/bin/python -m pip install -r requirements.txt

# Launch application
echo
echo "=========================================="
echo " QuickClip installed successfully!"
echo " Installation: $INSTALL_DIR"
echo "=========================================="
echo
echo "[6/6] Launching QuickClip..."
echo

exec "$INSTALL_DIR/.venv/bin/python" "$INSTALL_DIR/main.py"

