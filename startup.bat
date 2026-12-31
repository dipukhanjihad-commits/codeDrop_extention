@echo off
rem codeDrop_extention: double-click for the menu, or run: startup.bat run|clean
rem "startup.bat clean /y" cleans without asking.
setlocal EnableExtensions
cd /d "%~dp0" || exit /b 1
title codeDrop_extention
if "%~1"=="" goto menu
set "ACT="
for %%A in (run clean) do if /i "%~1"=="%%A" set "ACT=%%A"
if not defined ACT (
    echo Unknown option: %~1
    exit /b 1
)
call :%ACT% %2
exit /b %errorlevel%

:menu
echo.
echo ==== codeDrop_extention ====
echo   1  How to load the extension
echo   2  Delete unnecessary files and folders
echo   0  Exit
set "PICK="
set /p "PICK=Choose: "
if not defined PICK exit /b 0
if "%PICK%"=="0" exit /b 0
if "%PICK%"=="1" call :run
if "%PICK%"=="2" call :clean
goto menu

:run
echo 1. Open chrome://extensions and turn on Developer mode.
echo 2. Choose "Load unpacked" and pick this folder:
echo    %CD%
exit /b 0

:clean
echo This deletes only files that can be made again:
echo   .venv, venv, build, node_modules, __pycache__ and tool caches.
echo Your code, data, settings and finished exe files stay.
if /i not "%~1"=="/y" (
    choice /c YN /m "Delete them now"
    if errorlevel 2 exit /b 0
)
for %%D in (.venv venv build node_modules .pytest_cache .mypy_cache .ruff_cache) do if exist "%%D\" (
    echo Deleting %%D
    rd /s /q "%%D"
)
for /d %%D in (*.egg-info) do rd /s /q "%%D"
for /f "delims=" %%D in ('dir /s /b /ad __pycache__ 2^>nul') do if exist "%%D\" rd /s /q "%%D"
if exist ".venv\" (
    echo Some files are in use. Close the app and clean again.
    exit /b 1
)
echo Clean.
exit /b 0
