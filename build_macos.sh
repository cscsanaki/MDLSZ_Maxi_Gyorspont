#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
python3 -m pip install --upgrade pip
python3 -m pip install -r requirements.txt pyinstaller
python3 -m PyInstaller --noconfirm --clean --onedir --windowed --name "MDLSZ_Maxi_Gyorspont" --add-data "assets:assets" mdlsz_maxi_gyorspont.py
printf '
Kesz alkalmazas: dist/MDLSZ_Maxi_Gyorspont.app
'
