@echo off
echo Starting Enterprise Autonomous Knowledge Investigation Agent Backend...
cd backend
python -m uvicorn app.main:app --host 0.0.0.0 --port 8000 --reload
pause
