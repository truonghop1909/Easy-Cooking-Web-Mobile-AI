# PowerShell script to run the Flask AI Service app

# Set Python path
$pythonPath = "C:\Users\admin\AppData\Local\Programs\Python\Python311\python.exe"

# Check if Python exists
if (-not (Test-Path $pythonPath)) {
    Write-Host "Error: Python not found at $pythonPath" -ForegroundColor Red
    Write-Host "Please ensure Python 3.11 is installed."
    exit 1
}

# Run the Flask app
Write-Host "Starting AI Service Flask App..." -ForegroundColor Green
& $pythonPath app.py
