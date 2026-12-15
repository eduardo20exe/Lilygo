@echo off
chcp 65001 >nul
echo Fechando aplicativos abertos...

:: Encerra navegadores comuns
taskkill /F /T /IM chrome.exe >nul 2>&1
taskkill /F /T /IM msedge.exe >nul 2>&1
taskkill /F /T /IM firefox.exe >nul 2>&1
taskkill /F /T /IM opera.exe >nul 2>&1

:: Encerra editores, comunicadores e players
taskkill /F /T /IM code.exe >nul 2>&1
taskkill /F /T /IM notepad.exe >nul 2>&1
taskkill /F /T /IM discord.exe >nul 2>&1
taskkill /F /T /IM steam.exe >nul 2>&1
taskkill /F /T /IM vlc.exe >nul 2>&1

:: Encerra pacotes de escritorio
taskkill /F /T /IM WINWORD.EXE >nul 2>&1
taskkill /F /T /IM EXCEL.EXE >nul 2>&1
taskkill /F /T /IM POWERPNT.EXE >nul 2>&1

echo Concluido.
timeout /t 2 >nul