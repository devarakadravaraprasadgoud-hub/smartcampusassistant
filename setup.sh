#!/bin/bash

echo "🚀 Setting up Campus AI Chatbot..."

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo "❌ Node.js is not installed. Please install Node.js 18+ first."
    exit 1
fi

# Check Node.js version
NODE_VERSION=$(node -v | cut -d'v' -f2 | cut -d'.' -f1)
if [ "$NODE_VERSION" -lt 18 ]; then
    echo "❌ Node.js version 18+ is required. Current version: $(node -v)"
    exit 1
fi

echo "✅ Node.js $(node -v) detected"

# Check if PostgreSQL is installed
if ! command -v psql &> /dev/null; then
    echo "⚠️  PostgreSQL is not installed. Please install PostgreSQL 15+ first."
    echo "   You can use Docker to run PostgreSQL:"
    echo "   docker run --name postgres -e POSTGRES_PASSWORD=postgres -p 5432:5432 -d postgres:15"
    exit 1
fi

echo "✅ PostgreSQL detected"

# Install dependencies
echo "📦 Installing dependencies..."
npm run install-all

# Set up environment variables
if [ ! -f server/.env ]; then
    echo "📝 Creating environment file..."
    cp server/env.example server/.env
    echo "⚠️  Please edit server/.env with your configuration"
    echo "   - Set your DATABASE_URL"
    echo "   - Set your OPENAI_API_KEY"
    echo "   - Set your JWT_SECRET"
fi

echo "🎉 Setup complete!"
echo ""
echo "Next steps:"
echo "1. Edit server/.env with your configuration"
echo "2. Start the database (if not using Docker)"
echo "3. Run database migrations: cd server && npm run migrate"
echo "4. Seed the database: cd server && npm run seed"
echo "5. Start the development servers: npm run dev"
echo ""
echo "The application will be available at:"
echo "  Frontend: http://localhost:3000"
echo "  Backend:  http://localhost:5000"
