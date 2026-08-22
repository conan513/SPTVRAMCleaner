@echo off
setlocal EnableDelayedExpansion

:: ============================================================
::  SPTVRAMCleaner - Release Build Script
:: ============================================================
set "ROOT=%~dp0"
set "ROOT=%ROOT:~0,-1%"
set "PROJ_PATH=%ROOT%\SPTVRAMCleaner.csproj"
set "DIST_DIR=%ROOT%\dist"
set "MOD_NAME=SPTVRAMCleaner"
set "MOD_ID=com.matsix.sptvramcleaner"

echo.
echo ============================================================
echo   SPTVRAMCleaner  ^|  Release Build
echo ============================================================
echo.

:: -- 1. Clean & Build -----------------------------------------
echo [1/3] Building Release (netstandard2.1)...
dotnet build "%PROJ_PATH%" -c Release --nologo -v minimal
if errorlevel 1 (
    echo.
    echo [ERROR] Build failed!
    pause
    exit /b 1
)
echo        OK

:: -- 2. Prepare dist folder -----------------------------------
echo [2/3] Preparing dist structure...
set "PACKAGE_DIR=%DIST_DIR%\BepInEx\plugins\%MOD_NAME%"
if exist "%DIST_DIR%" rd /s /q "%DIST_DIR%"
mkdir "%PACKAGE_DIR%"

set "BIN_DIR=%ROOT%\bin\Release\netstandard2.1"
copy /y "%BIN_DIR%\SPTVRAMCleaner.dll" "%PACKAGE_DIR%\" >nul
if exist "%ROOT%\README.md" copy /y "%ROOT%\README.md" "%PACKAGE_DIR%\" >nul
if exist "%ROOT%\LICENSE.txt" copy /y "%ROOT%\LICENSE.txt" "%PACKAGE_DIR%\" >nul
echo        OK

:: -- 3. Create ZIP --------------------------------------------
echo [3/3] Creating distribution ZIP...
set "ZIP_NAME=%MOD_NAME%-Release.zip"
set "ZIP_PATH=%DIST_DIR%\%ZIP_NAME%"

powershell -NoProfile -Command ^
  "Compress-Archive -Path '%DIST_DIR%\BepInEx' -DestinationPath '%ZIP_PATH%' -Force"

if errorlevel 1 (
    echo.
    echo [ERROR] ZIP archive creation failed!
    pause
    exit /b 1
)

echo        OK
echo.
echo ============================================================
echo   BUILD COMPLETE
echo   Output DLL : %PACKAGE_DIR%\SPTVRAMCleaner.dll
echo   Archive    : %ZIP_PATH%
echo ============================================================
echo.

endlocal
