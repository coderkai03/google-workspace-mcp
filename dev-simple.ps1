# Simple development script that restarts on manual stop
# Usage: .\dev-simple.ps1

Write-Host "🔄 Starting MCP server..." -ForegroundColor Cyan
Write-Host "   Press Ctrl+C to stop, then restart manually" -ForegroundColor Gray
Write-Host ""

while ($true) {
    try {
        uv run main.py --transport streamable-http
    }
    catch {
        Write-Host "`n❌ Error: $_" -ForegroundColor Red
    }
    
    Write-Host "`n🔄 Server stopped. Restarting in 2 seconds..." -ForegroundColor Yellow
    Write-Host "   Press Ctrl+C again to exit completely" -ForegroundColor Gray
    Start-Sleep -Seconds 2
}
