#!/bin/bash

# Homygo Project Launcher
# This script helps you start the project with proper checks

echo "🚀 Starting Homygo Project..."
echo ""

# Check if node_modules exists
if [ ! -d "node_modules" ]; then
    echo "📦 Installing dependencies..."
    npm install
    echo ""
fi

# Check Node version
NODE_VERSION=$(node -v)
echo "📌 Node version: $NODE_VERSION"
echo ""

# Get current IP
echo "🌐 Your current IP address:"
curl -s ifconfig.me
echo ""
echo ""

# Check MongoDB connection
echo "⚠️  IMPORTANT: Before starting, ensure:"
echo "   1. Your IP is whitelisted in MongoDB Atlas"
echo "   2. Visit: https://cloud.mongodb.com/"
echo "   3. Go to: Network Access → Add IP Address"
echo "   4. Click: 'Allow Access from Anywhere'"
echo ""

read -p "Have you whitelisted your IP in MongoDB Atlas? (y/n) " -n 1 -r
echo ""

if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo ""
    echo "✅ Great! Starting server..."
    echo "🌍 Server will be available at: http://localhost:8080"
    echo ""
    echo "Press Ctrl+C to stop the server"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo ""
    npm start
else
    echo ""
    echo "❌ Please whitelist your IP first:"
    echo ""
    echo "Steps:"
    echo "1. Go to: https://cloud.mongodb.com/"
    echo "2. Click: Network Access (left sidebar)"
    echo "3. Click: Add IP Address"
    echo "4. Click: Allow Access from Anywhere"
    echo "5. Confirm and wait 1-2 minutes"
    echo "6. Run this script again: ./start.sh"
    echo ""
    echo "OR run manually:"
    echo "   npm start"
    echo ""
fi
