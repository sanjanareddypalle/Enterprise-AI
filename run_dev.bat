@echo off
echo Launching Enterprise Autonomous Knowledge Investigation Agent...
start cmd /k "cd backend && python -m uvicorn app.main:app --host 0.0.0.0 --port 8000 --reload"
start cmd /k "cd frontend && npm run dev"
echo Backend running on http://localhost:8000
echo Frontend running on http://localhost:3000
pause
