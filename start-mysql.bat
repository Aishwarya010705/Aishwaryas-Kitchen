@echo off
cd /d "%~dp0backend"
set /p DB_USER=MySQL username: 
set /p DB_PASSWORD=MySQL password (visible while typing): 
call mvn spring-boot:run -Dspring-boot.run.profiles=mysql
set DB_PASSWORD=
pause
