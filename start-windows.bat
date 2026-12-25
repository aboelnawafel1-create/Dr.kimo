@echo off
cd /d "%~dp0"
if not exist .env (
  copy .env.example .env >nul
  echo تم إنشاء ملف .env. افتحه واضبط DATABASE_URL و SESSION_SECRET وبيانات الإدارة ثم شغّل الملف مرة أخرى.
  pause
  exit /b 1
)
if not exist node_modules (
  echo Installing dependencies...
  call npm install
  if errorlevel 1 pause & exit /b 1
)
call npm start
pause
