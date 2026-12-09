@echo off
echo Deteniendo servicios de prueba (Backend, Dashboard, Simulador)...
taskkill /FI "WINDOWTITLE eq IoT Backend*" /T /F >nul 2>nul
taskkill /FI "WINDOWTITLE eq IoT Dashboard*" /T /F >nul 2>nul
taskkill /FI "WINDOWTITLE eq IoT Simulador*" /T /F >nul 2>nul
for /f "tokens=5" %%p in ('netstat -ano ^| findstr ":8000" ^| findstr "LISTENING"') do taskkill /PID %%p /T /F >nul 2>nul
for /f "tokens=5" %%p in ('netstat -ano ^| findstr ":8501" ^| findstr "LISTENING"') do taskkill /PID %%p /T /F >nul 2>nul
echo Listo.
ping -n 3 127.0.0.1 >nul
