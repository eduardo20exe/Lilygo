@echo off
chcp 65001 >nul

net session >nul 2>&1
if %errorLevel% neq 0 (
    powershell -NoP -Command "Start-Process '%~f0' -Verb RunAs"
    exit /b
)

echo ==================================================
echo Executando sfc /scannow...
echo ==================================================
sfc /scannow

echo.
echo ==================================================
echo Executando ipconfig /all...
echo ==================================================
ipconfig /all

echo.
echo Concluido.
pause