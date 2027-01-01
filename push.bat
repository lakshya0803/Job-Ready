@echo off
cd /d "%~dp0"
where git >nul 2>nul || (echo Git install nahi hai. git-scm.com se install karein. & pause & exit /b)
if not exist .git git init
git config user.name >nul || git config user.name "Lakshya Khare"
git config user.email >nul && goto commit
set /p EMAIL=Apna GitHub email likhein: 
git config user.email "%EMAIL%"
:commit
git add .
git commit -m "Update JobReady"
git branch -M main
git remote get-url origin >nul 2>nul || git remote add origin https://github.com/lakshya0803/Job-Ready.git
git push -u origin main
if errorlevel 1 (echo PUSH FAIL hua. Is window ka screenshot bhejein.) else (echo DONE! GitHub page refresh karein.)
pause
