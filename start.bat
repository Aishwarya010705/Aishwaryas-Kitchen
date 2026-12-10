@echo off
cd /d "%~dp0backend"
where mvn >nul 2>nul || (echo Install Apache Maven and add it to PATH.& pause & exit /b 1)
start "Kitchen browser" cmd /c "timeout /t 12 /nobreak >nul & start http://localhost:8085"
call mvn spring-boot:run
pause
