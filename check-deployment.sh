#!/bin/bash

# Vercel Deployment Preparation Script
# This script prepares your project for Vercel deployment

echo "======================================"
echo "Vercel Deployment Preparation"
echo "======================================"
echo ""

# Check if Git is initialized
if [ ! -d ".git" ]; then
    echo "❌ Git not initialized"
    echo "Run: git init"
    exit 1
else
    echo "✅ Git initialized"
fi

# Check if frontend dependencies are installed
if [ ! -d "frontend/node_modules" ]; then
    echo "⚠️  Frontend dependencies not installed"
    echo "Installing..."
    cd frontend && npm install && cd ..
    echo "✅ Frontend dependencies installed"
else
    echo "✅ Frontend dependencies installed"
fi

# Check if vercel.json exists
if [ -f "vercel.json" ]; then
    echo "✅ vercel.json exists"
else
    echo "❌ vercel.json missing"
    exit 1
fi

# Check if backend/api/index.py exists
if [ -f "backend/api/index.py" ]; then
    echo "✅ Backend serverless entry point exists"
else
    echo "❌ backend/api/index.py missing"
    exit 1
fi

# Check if requirements.txt exists
if [ -f "backend/requirements.txt" ]; then
    echo "✅ Backend requirements.txt exists"
else
    echo "❌ backend/requirements.txt missing"
    exit 1
fi

# Check environment files
if [ -f "frontend/.env.production" ]; then
    echo "✅ Production environment file exists"
else
    echo "❌ frontend/.env.production missing"
    exit 1
fi

echo ""
echo "======================================"
echo "All checks passed! ✅"
echo "======================================"
echo ""
echo "Next steps:"
echo "1. git add ."
echo "2. git commit -m 'Ready for Vercel'"
echo "3. git push origin main"
echo "4. Visit https://vercel.com/new"
echo "5. Import your repository"
echo "6. Click Deploy"
echo ""
echo "OR use Vercel CLI:"
echo "1. npm install -g vercel"
echo "2. vercel login"
echo "3. vercel --prod"
echo ""
