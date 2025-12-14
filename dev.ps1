# Development script with auto-reload using watchdog
# Usage: .\dev.ps1

Write-Host "🔄 Starting MCP server with auto-reload..." -ForegroundColor Cyan
Write-Host "   Watching for .py file changes..." -ForegroundColor Gray
Write-Host "   Press Ctrl+C to stop" -ForegroundColor Gray
Write-Host ""

# Run watchdog to watch for Python file changes
uv run python -m watchdog.watchmedo `
    auto-restart `
    --patterns="*.py" `
    --recursive `
    --directory="." `
    --command="uv run main.py --transport streamable-http"
