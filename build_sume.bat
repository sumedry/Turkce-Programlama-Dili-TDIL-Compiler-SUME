@echo off
taskkill /F /IM MyTurkishIDE.exe >nul 2>&1
taskkill /F /IM SUME.exe >nul 2>&1
rmdir /s /q build
set PATH=C:\msys64\mingw64\bin;%PATH%
cmake -G "Ninja" -B build
cmake --build build
