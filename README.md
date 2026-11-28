# QuickClip – Kali Linux Clipboard Manager

QuickClip is a clipboard manager designed for Kali Linux. It allows users to manage copied content and quickly access previously saved clipboard entries using global keyboard shortcuts.

The project is currently focused on Kali Linux with an X11 desktop session.

---

## Features

- Clipboard entry management
- Quick access to saved clipboard slots
- Global keyboard shortcuts
- Graphical user interface
- Simple installation process
- Python virtual environment support

## Keyboard Shortcuts

QuickClip uses the following global shortcut combination:

**Ctrl + Alt + Shift + Number (0–9)**

| Shortcut | Clipboard Slot |
|---|---|
| Ctrl + Alt + Shift + 0 | Slot 0 |
| Ctrl + Alt + Shift + 1 | Slot 1 |
| Ctrl + Alt + Shift + 2 | Slot 2 |
| Ctrl + Alt + Shift + 3 | Slot 3 |
| Ctrl + Alt + Shift + 4 | Slot 4 |
| Ctrl + Alt + Shift + 5 | Slot 5 |
| Ctrl + Alt + Shift + 6 | Slot 6 |
| Ctrl + Alt + Shift + 7 | Slot 7 |
| Ctrl + Alt + Shift + 8 | Slot 8 |
| Ctrl + Alt + Shift + 9 | Slot 9 |

**Note:** The shortcut detection uses shifted number symbols. A standard US keyboard layout is recommended.

---

# Installation

There are two ways to install QuickClip.

## Method 1 – Automatic Installation (Recommended)

This method uses the provided `install_quickclip.sh` script.

### Step 1: Clone the repository

Open your Kali Linux terminal and execute:

```bash
git clone https://github.com/YOUR_USERNAME/QuickClip.git
```

### Step 2: Enter the repository

```bash
cd QuickClip
```

### Step 3: Give execution permission to the installer

```bash
chmod +x install_quickclip.sh
```

### Step 4: Run the installer

```bash
./install_quickclip.sh
```

### What does the installer do?

The installer automatically:

1. Checks the desktop session.
2. Installs the required system dependencies.
3. Extracts `QuickClip_Kali_Linux.zip`.
4. Creates a Python virtual environment.
5. Installs the required Python packages from `requirements.txt`.
6. Starts QuickClip.

You may be asked for your Kali Linux password when installing system dependencies.

**That's it! QuickClip will start automatically after installation.**

---

## Method 2 – Manual Installation (Without Installer)

If you prefer not to use the installer script, you can install QuickClip manually.

### Step 1: Clone the repository

```bash
git clone https://github.com/YOUR_USERNAME/QuickClip.git
```

### Step 2: Enter the repository

```bash
cd QuickClip
```

### Step 3: Install system dependencies

```bash
sudo apt update
sudo apt install python3 python3-pip python3-venv unzip xclip xdotool -y
```

### Step 4: Extract the ZIP archive

```bash
unzip QuickClip_Kali_Linux.zip
```

Enter the extracted project directory containing `main.py` and `requirements.txt`.

For example, if the extracted directory is named `QuickClip`:

```bash
cd QuickClip
```

### Step 5: Create a Python virtual environment

```bash
python3 -m venv .venv
```

### Step 6: Activate the virtual environment

```bash
source .venv/bin/activate
```

### Step 7: Install Python dependencies

```bash
pip install --upgrade pip
pip install -r requirements.txt
```

### Step 8: Start QuickClip

```bash
python main.py
```

QuickClip should now launch.

---

## Requirements

- Kali Linux
- Python 3
- pip
- X11 desktop session
- xclip
- xdotool
- unzip

Check your desktop session:

```bash
echo $XDG_SESSION_TYPE
```

Expected output:

```text
x11
```

---

## Stopping QuickClip

If QuickClip is running from the terminal, you can stop it by pressing:

**Ctrl + C**

This sends an interrupt signal to the application.

**Alternative:**

Pressing **Ctrl + Z** suspends the application rather than closing it.

To terminate a suspended QuickClip process, run:

```bash
jobs
kill %1
```

If QuickClip is running in the background, identify its process and terminate it using its PID.



---

## Troubleshooting

### Global shortcuts are not working

Check whether you are using an X11 session:

```bash
echo $XDG_SESSION_TYPE
```

Install the clipboard utilities:

```bash
sudo apt install xclip xdotool -y
```

### Python dependency errors

Activate your virtual environment and reinstall dependencies:

```bash
source .venv/bin/activate
pip install -r requirements.txt
```

---

## Platform Support

| Operating System | Support |
|---|---|
| Kali Linux (X11) | Primary target |
| Windows | Planned for future development |
| macOS | Planned for future development |

---

## Contributing

Contributions, suggestions, and bug reports are welcome.

If you find a bug or want to suggest a feature, feel free to open an issue or submit a pull request.

---

## License

See the `LICENSE` file included in this repository.

---

## Disclaimer

QuickClip is intended for personal productivity and clipboard management.

Be careful when copying sensitive information such as passwords, API keys, and private data.

---

**QuickClip – Manage your clipboard. Access it faster.**
