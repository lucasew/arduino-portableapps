@echo off

rem cd to the folder where this script is
rem https://stackoverflow.com/questions/672693/windows-batch-file-starting-directory-when-run-as-admin
cd /d "%~dp0"

set COLOR_ERROR=47
set COLOR_SUCCESS=27

call :CheckRequirements || exit /b 1
call :GenerateAppInfo
call :CreateSymlink || exit /b 1

pause >nul
exit /b 0

:CheckRequirements
if not exist App\arduino\arduino.exe (
    echo Arduino not extracted in App\arduino
    color %COLOR_ERROR%
    pause > nul
    exit /b 1
)
exit /b 0

:GenerateAppInfo
for /f %%i in ('powershell "(Get-Item -path ./App/arduino/arduino.exe).VersionInfo.ProductVersion"') do set VERSION=%%i
set DISPVERSION=%VERSION:.=%

(
echo # Dont change information here cause it will be overwritten using setup.bat
echo [Version]
echo PackageVersion=%VERSION%
echo DisplayVersion=%DISPVERSION%
echo [Format]
echo Type=PortableApps.comFormat
echo Version=3.5
echo [Details]
echo Name=Arduino IDE
echo AppID=Arduino
echo Publisher=lucas59356@gmail.com ^& PortableApps.com
echo Homepage=arduino.cc
echo Category=Development
echo Description=Arduino IDE
echo Language=English
echo [License]
echo Shareable=true
echo OpenSource=true
echo Freeware=true
echo CommercialUse=true
echo [Control]
echo Icons=1
echo Start=App\arduino\arduino.exe
) > App\AppInfo\appinfo.ini
exit /b 0

:CreateSymlink
pushd App\arduino
net session 1>nul 2>nul
if %errorLevel% equ 0 (
    color %COLOR_SUCCESS%
) else (
    echo You are not an admin
    color %COLOR_ERROR%
    pause > nul
    popd
    exit /b 1
)
echo Creating symlink to data
mklink /D portable ..\..\Data
popd
exit /b 0