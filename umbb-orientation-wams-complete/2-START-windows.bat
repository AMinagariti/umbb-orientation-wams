@echo off
title UMBB Orientation Portal - Launcher
set "PATH=%LOCALAPPDATA%\Python\pythoncore-3.14-64\Scripts;%LOCALAPPDATA%\Python\bin;%PATH%"

echo Starting UMBB Django Microservices ^& Frontend...

start "UMBB Auth Service (4001)" cmd /k "cd /d "%~dp0django-auth" && python manage.py runserver 0.0.0.0:4001"
timeout /t 2 /nobreak >nul

start "UMBB API Service (4000)" cmd /k "cd /d "%~dp0django-api" && python manage.py runserver 0.0.0.0:4000"
timeout /t 2 /nobreak >nul

start "UMBB Frontend UI (8080)" cmd /k "cd /d "%~dp0ui-service\public" && python -m http.server 8080"
timeout /t 2 /nobreak >nul

start "" "http://localhost:8080/index.html"

echo.
echo ========================================================
echo  All services started!
echo  - Student Portal : http://localhost:8080/index.html
echo  - Faculties Page : http://localhost:8080/faculties.html
echo  - Admin Console  : http://localhost:8080/admin.html
echo  - Swagger API    : http://localhost:4000/api/docs/
echo ========================================================
pause
