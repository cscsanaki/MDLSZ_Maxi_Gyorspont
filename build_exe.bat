@echo off
cd /d "%~dp0"
python -m pip install --upgrade pip
python -m pip install -r requirements.txt pyinstaller
python -m PyInstaller --noconfirm --clean --onefile --windowed --name "MDLSZ_Maxi_Gyorspont" --add-data "assets;assets" mdlsz_maxi_gyorspont.py
if errorlevel 1 (
  echo A build sikertelen.
  pause
  exit /b 1
)
echo.
echo A kesz fajl: dist\MDLSZ_Maxi_Gyorspont.exe
pause
