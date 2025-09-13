@echo off
echo 🚀 Setting up Campus AI Chatbot...

REM Check if Node.js is installed
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Node.js is not installed. Please install Node.js 18+ first.
    pause
    exit /b 1
)

echo ✅ Node.js detected

REM Check if npm is installed
npm --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ npm is not installed. Please install npm first.
    pause
    exit /b 1
)

echo ✅ npm detected

REM Install dependencies
echo 📦 Installing dependencies...
call npm run install-all

REM Set up environment variables
if not exist server\.env (
    echo 📝 Creating environment file...
    copy server\env.example server\.env
    echo ⚠️  Please edit server\.env with your configuration
    echo    - Set your DATABASE_URL
    echo    - Set your OPENAI_API_KEY
    echo    - Set your JWT_SECRET
)

echo 🎉 Setup complete!
echo.
echo Next steps:
echo 1. Edit server\.env with your configuration
echo 2. Start the database (if not using Docker)
echo 3. Run database migrations: cd server ^&^& npm run migrate
echo 4. Seed the database: cd server ^&^& npm run seed
echo 5. Start the development servers: npm run dev
echo.
echo The application will be available at:
echo   Frontend: http://localhost:3000
echo   Backend:  http://localhost:5000
pause
