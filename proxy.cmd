@echo off
set "PROXY=http://127.0.0.1:7897"

if /i "%~1"=="start" (
    set "HTTP_PROXY=%PROXY%"
    set "HTTPS_PROXY=%PROXY%"
    echo Proxy enabled: %PROXY%
    exit /b
)

if /i "%~1"=="stop" (
    set "HTTP_PROXY="
    set "HTTPS_PROXY="
    echo Proxy disabled
    exit /b
)

echo Usage:
echo proxy start    Enable proxy for current cmd
echo proxy stop     Disable proxy for current cmd