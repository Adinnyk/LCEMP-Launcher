@echo off
chcp 65001 >nul
title LCEMP Launcher
color 0A

set config=launcher.cfg

:: default values
set username=
set ip=
set port=

:: load config if it exists
if exist "%config%" (
    for /f "tokens=1,2 delims==" %%A in (%config%) do (
        set %%A=%%B
    )
)

:menu
cls
echo.
echo  ██╗      ██████╗███████╗███╗   ███╗██████╗ 
echo  ██║     ██╔════╝██╔════╝████╗ ████║██╔══██╗
echo  ██║     ██║     █████╗  ██╔████╔██║██████╔╝
echo  ██║     ██║     ██╔══╝  ██║╚██╔╝██║██╔═══╝ 
echo  ███████╗╚██████╗███████╗██║ ╚═╝ ██║██║     
echo  ╚══════╝ ╚═════╝╚══════╝╚═╝     ╚═╝╚═╝     
echo.
echo  ██╗      █████╗ ██╗   ██╗███╗   ██╗ ██████╗██╗  ██╗███████╗██████╗ 
echo  ██║     ██╔══██╗██║   ██║████╗  ██║██╔════╝██║  ██║██╔════╝██╔══██╗
echo  ██║     ███████║██║   ██║██╔██╗ ██║██║     ███████║█████╗  ██████╔╝
echo  ██║     ██╔══██║██║   ██║██║╚██╗██║██║     ██╔══██║██╔══╝  ██╔══██╗
echo  ███████╗██║  ██║╚██████╔╝██║ ╚████║╚██████╗██║  ██║███████╗██║  ██║
echo  ╚══════╝╚═╝  ╚═╝ ╚═════╝ ╚═╝  ╚═══╝ ╚═════╝╚═╝  ╚═╝╚══════╝╚═╝  ╚═╝
echo.
echo ================= LCEMP CLIENT CONFIG =================
echo.

call :status Username "%username%"
call :status IP "%ip%"
call :status Port "%port%"

echo.
echo =======================================================
echo.
echo 1 - Set Username
echo 2 - Set IP
echo 3 - Set Port
echo 4 - Launch Client
echo 5 - Clear Config
echo 6 - Exit
echo.

set /p choice=Select option: 

if "%choice%"=="1" (
    cls
    echo Current Username: %username%
    echo.
    set /p "username=Enter New Username: "
    call :save
    goto menu
)

if "%choice%"=="2" (
cls
echo Current Server IP: %ip%
echo.
set /p ip=Enter Server IP: 
call :save
goto menu
)

if "%choice%"=="3" (
cls
echo Current Server Port: %port%
echo.
set /p port=Enter Port: 
call :save
goto menu
)

if "%choice%"=="4" goto launch
if "%choice%"=="5" (
    cls
    if exist "%config%" (
        del "%config%" /f >nul 2>&1
        echo Launcher Config Deleted!
    ) else (
        echo Config NOT deleted (doesn't exist)
    )
    pause
    goto menu
)
if "%choice%"=="6" exit

goto menu


:status
if "%~2"=="" (
echo %1: [DISABLED]
) else (
echo %1: [ENABLED]
)
exit /b


:save
(
echo username=%username%
echo ip=%ip%
echo port=%port%
) > "%config%"
exit /b


:launch
cls
echo Launching LCEMP Client...
echo.

set args=

if not "%username%"=="" set args=%args% -name %username%
if not "%ip%"=="" set args=%args% -ip %ip%
if not "%port%"=="" set args=%args% -port %port%

echo Minecraft.Client.exe %args%
echo.

start "" "Minecraft.Client.exe" %args%

echo.
echo Client started.
pause
exit