@echo off
echo Starting Campus AI Chatbot...
cd /d "C:\Users\VARA PRASAD\OneDrive\Desktop\ai chatbot"
set PATH=%PATH%;C:\Program Files\nodejs

echo Starting Backend Server...
start "Backend Server" cmd /k "cd server && npm run dev"

timeout /t 3 /nobreak > nul

echo Starting Frontend Server...
start "Frontend Server" cmd /k "cd client && npm start"

echo.
echo Both servers are starting...
echo Frontend: http://localhost:3000
echo Backend: http://localhost:5000
echo.
echo Press any key to close this window...
pause > nul
