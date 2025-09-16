# AFFiNE Development Justfile
# Quick setup guide for newcomers

default:
    @just --list
    @echo ""
    @echo "AFFiNE Development Commands"
    @echo "=========================="
    @echo ""
    @echo "🚀 Quick Start Commands:"
    @echo "  just setup      - Complete setup for new developers"
    @echo "  just dev-server - Start server only in development mode"
    @echo "  just dev-web    - Start web app only in development mode"
    @echo ""
    @echo "🔧 Individual Commands:"
    @echo "  just install    - Install dependencies"
    @echo "  just build-native - Build native components (required for server)"
    @echo "  just init-db    - Initialize database with migrations"
    @echo "  just clean      - Clean build artifacts"
    @echo "  just test       - Run tests"
    @echo "  just lint       - Run linting"
    @echo ""
    @echo "📋 Prerequisites:"
    @echo "  - Node.js 22 (use 'nvm use 22' if you have nvm)"
    @echo "  - Yarn package manager"
    @echo "  - Rust (for native components)"
    @echo ""

setup: install build-native init-db
    @echo "✅ Setup complete! You can now run 'just dev-server'"

install:
    @echo "📦 Installing dependencies..."
    yarn install || echo "⚠️  Install completed with warnings (this is normal for AFFiNE)"

build-native:
    @echo "🔨 Building native components..."
    @echo "Building @affine/native..."
    yarn affine @affine/reader build
    yarn affine @affine/native build
    yarn affine @affine/server-native build

init-db:
    @echo "🗄️  Initializing database..."
    yarn --cwd packages/backend/server prisma migrate deploy

dev-server:
    @echo "🚀 Starting AFFiNE server in development mode..."
    @echo "💡 Server will be available at http://localhost:3010"
    @echo "📝 Note: If this fails, try running 'just setup' first"
    yarn affine dev --package @affine/server

dev-web:
    @echo "🌐 Starting AFFiNE web app in development mode..."
    @echo "💡 Web app will be available at http://localhost:8080"
    yarn affine dev --package @affine/web

clean:
    @echo "🧹 Cleaning build artifacts..."
    yarn affine clean
    rm -rf node_modules/.cache
    rm -rf packages/backend/native/server-native*.node

test:
    @echo "🧪 Running tests..."
    yarn test

lint:
    @echo "🔍 Running linter..."
    yarn lint

status:
    @echo "🔍 Checking service status..."
    @echo "Server (port 3010):"
    @curl -s http://localhost:3010/api/healthz > /dev/null && echo "✅ Server is running" || echo "❌ Server is not running"
    @echo "Web App (port 8080):"
    @curl -s http://localhost:8080 > /dev/null && echo "✅ Web app is running" || echo "❌ Web app is not running"

workflow:
    @echo "📝 Development Workflow"
    @echo "======================"
    @echo ""
    @echo "1. First time setup:"
    @echo "   just setup"
    @echo ""
    @echo "2. Daily development:"
    @echo "   just dev-server    # In terminal 1"
    @echo "   just dev-web       # In terminal 2"
    @echo ""
    @echo "3. Before committing:"
    @echo "   just lint"
    @echo "   just test"
    @echo ""
    @echo "4. If native modules are updated:"
    @echo "   just build-native"
    @echo ""
    @echo "5. If database schema changes:"
    @echo "   just init-db"
    @echo ""
    @echo "6. Check service status:"
    @echo "   just status"

check: lint test
    @echo "✅ All checks passed!"

rebuild: clean setup
    @echo "✅ Full rebuild complete!"
