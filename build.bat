
@echo off
setlocal

echo ========================================
echo       RAYLIB PLAYGROUND BUILDER
echo ========================================

REM Initialize Visual Studio environment
set "VSDEVCMD=C:\Program Files (x86)\Microsoft Visual Studio\18\BuildTools\Common7\Tools\VsDevCmd.bat"

if not exist "%VSDEVCMD%" (
    echo ERROR: Visual Studio environment not found.
    exit /b 1
)

call "%VSDEVCMD%" -arch=x64 -host_arch=x64

if errorlevel 1 exit /b 1

REM Set our intended vcpkg installation AFTER VS initialization
set "VCPKG_ROOT=C:\dev\vcpkg"

echo.
echo Using vcpkg: %VCPKG_ROOT%
echo.

if not exist "%VCPKG_ROOT%\scripts\buildsystems\vcpkg.cmake" (
    echo ERROR: vcpkg toolchain file not found.
    exit /b 1
)

REM Configure project
cmake -S . -B build ^
    -DCMAKE_TOOLCHAIN_FILE="%VCPKG_ROOT%\scripts\buildsystems\vcpkg.cmake" ^
    -DVCPKG_TARGET_TRIPLET=x64-windows

if errorlevel 1 exit /b 1

REM Compile application
cmake --build build --config Debug

if errorlevel 1 exit /b 1

echo.
echo BUILD SUCCESSFUL!
echo.

REM Launch application
if exist "build\Debug\raylib_playground.exe" (
    start "" "build\Debug\raylib_playground.exe"
) else (
    echo ERROR: Executable not found.
    exit /b 1
)

endlocal
