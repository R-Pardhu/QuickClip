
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

# Check ZIP file
if [[ ! -f "$SCRIPT_DIR/$PROJECT_ZIP" ]]; then
    echo "[ERROR] ZIP file not found: $PROJECT_ZIP"
    exit 1
fi

# Check desktop session
if [[ "${XDG_SESSION_TYPE:-}" != "x11" ]]; then
    echo "[WARNING] QuickClip is designed for X11."
    echo "Detected session: ${XDG_SESSION_TYPE:-unknown}"

    read -r -p "Continue anyway? (y/n): " answer

    if [[ ! "$answer" =~ ^[Yy]$ ]]; then
        exit 1
    fi
fi

# Install system dependencies
echo
echo "[1/6] Installing system dependencies..."

sudo apt update

sudo apt install -y \
    python3 \
    python3-pip \
    python3-venv \
    unzip \
    xclip \
    xdotool

# Extract ZIP
echo
echo "[2/6] Extracting QuickClip..."

unzip -q "$SCRIPT_DIR/$PROJECT_ZIP" -d "$TEMP_DIR"

# Locate project directory
echo
echo "[3/6] Locating project files..."

PROJECT_DIR=""

while IFS= read -r -d '' file; do
    candidate="$(dirname "$file")"

    if [[ -f "$candidate/requirements.txt" ]]; then
        PROJECT_DIR="$candidate"
        break
    fi
done < <(find "$TEMP_DIR" -maxdepth 5 -type f -name "main.py" -print0)

if [[ -z "$PROJECT_DIR" ]]; then
    echo "[ERROR] Could not find main.py and requirements.txt."
    echo "Please check the ZIP archive structure."
    exit 1
fi

echo "[INFO] Project found: $PROJECT_DIR"

# Prepare installation directory
echo
echo "[4/6] Preparing installation directory..."

mkdir -p "$INSTALL_DIR"

cp -a "$PROJECT_DIR"/. "$INSTALL_DIR"/

cd "$INSTALL_DIR"

# Create virtual environment
echo
echo "[5/6] Creating virtual environment..."

if [[ ! -f ".venv/bin/python" ]]; then
    python3 -m venv .venv
fi

# Install Python dependencies
echo
echo "Installing Python dependencies..."

.venv/bin/python -m pip install --upgrade pip

.venv/bin/python -m pip install -r requirements.txt

# Remove temporary extraction directory
cleanup
trap - EXIT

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
