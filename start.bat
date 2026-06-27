@echo off
echo =========================================
echo Starting Fall Detection System...
echo =========================================

echo [1/2] Starting go2rtc...
cd /d "%~dp0go2rtc"
start "go2rtc server" cmd /c "go2rtc.exe"

echo [2/2] Starting Fall Detection Web...
cd /d "%~dp0my_hass_addon_public\fall_detection_web"

if not exist "venv\Scripts\activate.bat" (
    echo Creating Python virtual environment...
    python -m venv venv
    call venv\Scripts\activate.bat
    echo Installing dependencies...
    pip install -r requirements.txt
) else (
    call venv\Scripts\activate.bat
)

echo Starting Web server...
start "Fall Detection Web" cmd /k "uvicorn app:app --host 0.0.0.0 --port 8090"

echo =========================================
echo System started successfully!
echo Web interface is available at: http://localhost:8090
echo =========================================
pause
