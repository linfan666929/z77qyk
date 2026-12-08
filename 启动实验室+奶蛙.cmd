@echo off
chcp 65001 >nul
title 物理实验室 + 奶蛙桌宠（真 exe）
cd /d "%~dp0"

set "NODE=%USERPROFILE%\.dsh\dsh-runtimes\dsh-primary-runtime\dependencies\node\bin\node.exe"
if not exist "%NODE%" set "NODE=node"

echo.
echo   ================================================
echo    物理实验室（浏览器） + 奶蛙桌宠（真 exe）
echo   ================================================
echo.

rem 1) 启动本地服务器（若端口已被占用会自动失败，不影响）
start "physics-lab-server" /min "" "%NODE%" "serve.js" 8092
timeout /t 2 >nul

rem 2) 打开实验室页面
start "" "http://127.0.0.1:8092/"

rem 3) 启动真正的奶蛙桌宠 exe（新版 ChatPet，与原文件一模一样）
if exist "C:\Users\pc\Desktop\NaiWaChatPet\NaiWaChatPet.exe" (
  start "" "C:\Users\pc\Desktop\NaiWaChatPet\NaiWaChatPet.exe"
  echo   [OK] 新版奶蛙 ChatPet 已启动
) else if exist "C:\Users\pc\Desktop\naiwa-pet\奶蛙桌宠.exe" (
  start "" "C:\Users\pc\Desktop\naiwa-pet\奶蛙桌宠.exe"
  echo   [OK] 旧版奶蛙桌宠已启动
) else (
  echo   [提示] 没找到奶蛙 exe，请确认路径
)

echo.
echo   实验室在浏览器里，奶蛙在电脑桌面上，两个一起用。
echo   关闭这个窗口不影响它们运行。
echo.
timeout /t 4 >nul
