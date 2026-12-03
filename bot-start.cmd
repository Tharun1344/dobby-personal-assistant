@echo off
cd /d "E:\opencode 2\dobby-interactive"
:loop
if exist "E:\opencode 2\dobby-interactive\.bot-stop" (
  timeout /t 15 >nul
  goto loop
)
node index.js >> "E:\HermesPC\data\logs\dobby-bot.log" 2>&1
echo [%DATE% %TIME%] node exited with %ERRORLEVEL%, restarting in 5s >> "E:\HermesPC\data\logs\dobby-bot.log"
timeout /t 5 >nul
goto loop
