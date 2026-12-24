# AzaharPlus Libretro Core for macOS (Apple Silicon / arm64)

Unofficial precompiled **AzaharPlus** Libretro core (`azahar_libretro.dylib`) and reproducible build script for **RetroArch on macOS Apple Silicon (M1 / M2 / M3 / M4)**.

> **Built from:** [AzaharPlus/AzaharPlus](https://github.com/AzaharPlus/AzaharPlus) (`AZAHAR_PLUS_2127_1_A` / `2127.1-A`)  
> **Target:** `macOS 11.0+` · `arm64` (Apple Silicon native) · `Vulkan (MoltenVK)`

---

## Overview

Upstream **AzaharPlus** currently publishes standalone applications (macOS, Windows, Linux, Android), while prebuilt **Libretro / RetroArch** `.dylib` cores for macOS Apple Silicon are not distributed in official releases.

This repository provides:
1. A clean, stripped, ad-hoc signed **`azahar_libretro.dylib`** binary (`dist/`) compiled directly from the official AzaharPlus unified source tarball (`-DENABLE_LIBRETRO=ON`).
2. A one-command build script (`build_macos_arm64.sh`) so anyone on Apple Silicon can audit and rebuild the core from upstream source at any time.

---

## Repository Contents

```text
azaharplus-libretro-macos/
├── dist/
│   ├── azahar_libretro.dylib      # Native macOS arm64 Libretro core (ad-hoc signed)
│   └── azahar_libretro.dylib.zip  # Compressed archive for release distribution
├── build_macos_arm64.sh           # Automated macOS arm64 build script
├── .gitignore
└── README.md
```

---

## Installation (RetroArch on macOS)

> **Important:** Use the official **RetroArch Metal** build from [retroarch.com](https://www.retroarch.com/) (or `brew install --cask retroarch-metal`). The Mac App Store version of RetroArch is sandboxed and does not allow loading external `.dylib` cores.

1. Download `dist/azahar_libretro.dylib` (or extract `dist/azahar_libretro.dylib.zip`).
2. Copy `azahar_libretro.dylib` into your RetroArch cores directory:
   ```bash
   cp azahar_libretro.dylib "$HOME/Library/Application Support/RetroArch/cores/"
   ```
3. *(Optional)* If macOS Gatekeeper flags the file after downloading via a browser, clear the quarantine attribute:
   ```bash
   xattr -dr com.apple.quarantine "$HOME/Library/Application Support/RetroArch/cores/azahar_libretro.dylib"
   ```
4. Launch **RetroArch Metal**:
   - **Recommended Video Driver:** Keep `metal` in **Settings → Drivers → Video** (RetroArch automatically negotiates `vulkan` via MoltenVK when launching the 3DS core and restores `metal` afterward, avoiding dual-monitor DPI scaling issues in menus).
   - Load your legitimately dumped `.3ds` / `.cci` / `.cxi` / `.3dsx` content using **Nintendo - 3DS (Azahar)**.

### Recommended Core Options
Open **Quick Menu → Core Options** while in-game to customize:
- **Screen Layout:** `Side by Side` (horizontal) or `Large Screen, Small Screen`
- **Resolution Factor:** `2x` or `3x` (runs smoothly at 60 FPS on M-series Macs)

---

## Build from Source

### Prerequisites
- macOS on **Apple Silicon (arm64)**
- **Xcode Command Line Tools** (`xcode-select --install`)
- **Homebrew** (`cmake`, `ninja`, `spirv-tools` — installed automatically by the script)

### Build Command
```bash
chmod +x build_macos_arm64.sh
./build_macos_arm64.sh 2127.1-A
```

To build a newer AzaharPlus release tag, pass the version string (e.g. `./build_macos_arm64.sh <version>`). The compiled, stripped, and ad-hoc signed binary will be saved to `dist/azahar_libretro.dylib` and `dist/azahar_libretro.dylib.zip`.

---

## Credits & Upstream Projects

All emulator development, core architecture, and credit belong entirely to the upstream authors and contributors:
- **AzaharPlus:** [github.com/AzaharPlus/AzaharPlus](https://github.com/AzaharPlus/AzaharPlus)
- **Azahar Emulator:** [github.com/azahar-emu/azahar](https://github.com/azahar-emu/azahar)
- **Citra Emulator** & **Libretro / RetroArch** teams

---

## Disclaimer & Takedown Policy

- **Unofficial Build:** This repository is an independent, unofficial community build and is **not affiliated with, endorsed by, or supported by** the AzaharPlus team, Azahar team, Libretro, or Nintendo.
- **No Copyrighted Content:** This repository contains **no game ROMs, BIOS files, firmware dumps, encryption keys (`aes_keys.txt`), or proprietary software**. Users must legally obtain and dump their own games and system files.
- **As-Is Warranty:** All scripts and binaries are provided **"as is"** for personal, educational, and software-preservation purposes, without warranty of any kind.
- **License:** Built from upstream open-source code licensed under the **GNU General Public License v2.0 (or later)** (`GPL-2.0-or-later`). Full corresponding source code is publicly available at [AzaharPlus/AzaharPlus](https://github.com/AzaharPlus/AzaharPlus) and via the exact release tarball referenced in `build_macos_arm64.sh`.
- **Takedown Request:** If you are an upstream maintainer, contributor, or rights holder and would like any binaries, scripts, or this repository modified or removed, please **open an issue or contact the repository owner**, and it will be **taken down promptly and without hesitation**.
