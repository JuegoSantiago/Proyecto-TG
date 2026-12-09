@echo off
setlocal
cd /d "%~dp0"

set "PY=python"
where python >nul 2>nul || set "PY=py"

echo ========================================================
echo    SISTEMA IoT - MODO PRUEBA (1 clic)
echo ========================================================
echo.

if not exist ".env" (
    echo [ERROR] No existe el archivo .env en la raiz del proyecto.
    echo         Copia .env.example a .env y configura DATABASE_URL.
    pause
    exit /b 1
)

echo [0/3] Verificando dependencias...
%PY% -c "import fastapi, uvicorn, streamlit, requests" >nul 2>nul
if errorlevel 1 (
    echo       Instalando dependencias ^(puede tardar varios minutos^)...
    %PY% -m pip install -r requirements.txt
    if errorlevel 1 (
        echo [ERROR] Fallo la instalacion de dependencias.
        pause
        exit /b 1
    )
)

echo [1/3] Iniciando Backend en http://localhost:8000 ...
start "IoT Backend" cmd /k "%PY% -m uvicorn app.main:app --port 8000"
echo       Esperando que el backend cargue el modelo LSTM...
ping -n 11 127.0.0.1 >nul

echo [2/3] Iniciando Dashboard en http://localhost:8501 ...
start "IoT Dashboard" cmd /k "%PY% -m streamlit run dashboard.py"
ping -n 6 127.0.0.1 >nul

echo [3/3] Iniciando Simulador (dispositivo 1, cada 3s -> Railway produccion) ...
start "IoT Simulador" cmd /k "%PY% scripts\simulador_realista.py --host https://proyecto-production-bb60.up.railway.app --device 1 --interval 3"

echo.
echo ========================================================
echo    TODO EN MARCHA - Se abrieron 3 ventanas
echo ========================================================
echo    Backend:   http://localhost:8000
echo    Docs API:  http://localhost:8000/docs
echo    Dashboard: http://localhost:8501
echo    Simulador: https://proyecto-production-bb60.up.railway.app
echo.
echo    Registrate/ingresa en el Dashboard para ver los datos.
echo    Para detener: cerra las 3 ventanas o ejecuta
echo    detener_prueba.bat
echo ========================================================
pause
