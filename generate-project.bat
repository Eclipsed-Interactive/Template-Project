@echo off

setlocal

@REM  if not exist "%CD%\.plugin" (
@REM      call Tools/setup.bat :Setup
@REM  ) 

@REM  if "%~1"=="" (
@REM      set "LIBRARY_TYPE=SHARED"
@REM  ) else (
@REM      set "LIBRARY_TYPE=%~1"
@REM  )

cmake -G "Visual Studio 18 2026"    ^
    -T host=x64                     ^
    -S .                            ^
    -B Temp/Library/DLL-Plugin-Binary

endlocal

pause