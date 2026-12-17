@echo off
setlocal
cd /d "%~dp0"

echo Checking Node.js and npm...
where node >nul 2>nul
if errorlevel 1 goto no_node
where npm >nul 2>nul
if errorlevel 1 goto no_npm

if not exist "node_modules\tailwindcss\package.json" (
  echo Installing packages...
  call npm install
  if errorlevel 1 goto failed
)

echo Building Tailwind CSS...
call npm run build
if errorlevel 1 goto failed

echo.
echo SUCCESS: tailwind.css has been generated in this folder.
echo Keep index.html and tailwind.css together when publishing.
echo.
pause
exit /b 0

:no_node
echo ERROR: Node.js was not found. Install Node.js LTS, then reopen Command Prompt.
goto failed_pause

:no_npm
echo ERROR: npm was not found. Reinstall Node.js with npm included.
goto failed_pause

:failed
echo.
echo ERROR: Build failed. Read the error messages above.

:failed_pause
echo.
pause
exit /b 1
