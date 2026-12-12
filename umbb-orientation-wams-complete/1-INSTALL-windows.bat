@echo off
title UMBB Orientation Portal - Installation
set "PATH=%LOCALAPPDATA%\Python\pythoncore-3.14-64\Scripts;%LOCALAPPDATA%\Python\bin;%PATH%"

echo ========================================================
echo  UMBB Orientation Microservices - Windows Setup
echo ========================================================
echo.

echo [1/4] Checking Python...
python --version
if errorlevel 1 (
    echo [ERROR] Python was not found. Please install Python 3.10+ and retry.
    pause
    exit /b 1
)

echo.
echo [2/4] Installing django-auth dependencies ^& initializing database...
cd /d "%~dp0django-auth"
python -m pip install --upgrade pip
python -m pip install -r requirements.txt
python manage.py makemigrations --noinput
python manage.py migrate --noinput
python manage.py ensure_admin

echo.
echo [3/4] Installing django-api dependencies ^& seeding UMBB catalog...
cd /d "%~dp0django-api"
python -m pip install -r requirements.txt
python manage.py makemigrations catalog --noinput
python manage.py migrate --noinput
python manage.py ensure_admin
python manage.py seed_umbb

echo.
echo [4/4] Installing django-worker dependencies...
cd /d "%~dp0django-worker"
python -m pip install -r requirements.txt

cd /d "%~dp0"
echo.
echo ========================================================
echo  Installation Complete!
echo  Admin Login : admin / Strong#UMBB#2026$Secret!
echo  Next Step   : Double-click 2-START-windows.bat
echo ========================================================
pause
