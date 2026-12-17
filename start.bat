@echo off
chcp 65001 >nul
title LAN-Chat 服务器
cd /d "%~dp0"

netstat -ano | findstr ":3000" | findstr "LISTENING" >nul 2>&1
if not errorlevel 1 (
  for /f "tokens=5" %%a in ('netstat -ano ^| findstr ":3000" ^| findstr "LISTENING"') do taskkill /F /PID %%a >nul 2>&1
  timeout /t 2 /nobreak >nul
)

echo ============================================
echo   微信 · 局域网  服务端
echo ============================================
echo.
echo   日志：本窗口实时显示，并保存到 files\server.log
echo.
echo   公网访问（别人免安装）：在下方命令行输入
echo     1. domain 你的域名.com     （首次输入一次，自动保存）
echo     2. tunnel auto named lan-chat
echo   下次启动会自动读取域名，无需重新输入。
echo.
echo   停止服务：输入 stop 或关闭本窗口
echo ============================================
echo.

set PORT=3000
if not exist files mkdir files
node --expose-gc --max-old-space-size=1024 --optimize-for-size server.js
