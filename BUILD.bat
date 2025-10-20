@echo off
setlocal

set "APP_NAME=Gon-e-Tools"
set "ENTRY_SCRIPT=%CD%\src\main.py"

rmdir /s /q build dist >nul 2>&1
del /q "%APP_NAME%.spec" >nul 2>&1

rem ===== Ensure venv exists & activate =====
if not exist ".venv\Scripts\python.exe" (
  py -m venv .venv || (echo ERROR: creating venv & exit /b 1)
)
call .venv\Scripts\activate || (echo ERROR: activating venv & exit /b 1)

rem ===== Upgrade tooling =====
python -m pip install --upgrade pip  >nul || (echo ERROR: upgrading tooling & exit /b 1)

rem ===== Ensure build-time tools present =====
pip install pyinstaller pywin32 pystray >nul || (echo ERROR: installing dependencies & exit /b 1)

pyinstaller %ENTRY_SCRIPT% ^
  --name %APP_NAME% ^
  --noconfirm ^
  --onefile ^
  --paths src ^
  --noconsole ^
  --icon "img\app.ico" ^
  --add-data "img;img" ^
  --hidden-import pystray._win32 ^
  --hidden-import win32api ^
  --hidden-import win32gui ^
  --hidden-import win32con

rem ===== Copy config.ini next to the EXE =====
if exist "config.ini" (
  copy /Y "config.ini" "dist\config.ini" >nul
)

echo.
echo ============================================
echo Build complete! See dist\%APP_NAME%.exe
echo ============================================
