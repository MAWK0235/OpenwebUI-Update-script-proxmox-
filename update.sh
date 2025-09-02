#!/bin/bash

# -----------------------
# OpenWebUI Update Script
# -----------------------

set -e  # Exit immediately on error

cd /opt/open-webui || { echo "❌ Directory /opt/open-webui not found!"; exit 1; }

echo "🔄 Updating OpenWebUI..."

# --- Backend ---
echo "📦 Updating Python backend dependencies..."
pip install -r backend/requirements.txt --upgrade || {
  echo "❌ Failed to install Python packages"
  exit 1
}

# --- Frontend ---
echo "🌐 Updating frontend dependencies..."
npm install --legacy-peer-deps || {
  echo "❌ npm install failed"
  exit 1
}

echo "📦 Installing missing @tiptap/suggestion dependency..."
npm install @tiptap/suggestion --legacy-peer-deps || {
  echo "❌ Failed to install @tiptap/suggestion"
  exit 1
}

echo "📦 Installing missing y-protocols dependency..."
npm install y-protocols --legacy-peer-deps || {
  echo "❌ Failed to install y-protocols"
  exit 1
}

echo "🛠️ Building frontend..."
npm run build || {
  echo "❌ Frontend build failed"
  exit 1
}

echo "✅ OpenWebUI update complete!"
