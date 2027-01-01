# JobReady

A full-stack placement preparation platform: skill assessment, personalised roadmap, resume builder with AI review,
voice mock interviews with AI feedback, and a job application tracker.

## Features
- Secure signup and login (hashed passwords, sessions, CSRF protection)
- Placement assessment across DSA, DBMS, OOP, SQL, OS, Networks and Aptitude with level detection
- Rule-based 4-week roadmap and analytics dashboard (Chart.js)
- Resume builder: live preview, 5 templates, ATS checklist, PDF export, AI review
- Mock interview: 36 questions, voice answers, speaking analysis, AI feedback
- Job tracker: Kanban-style status board with deadline alerts
- Coding practice: 100 problems in 5 levels, solved in the browser (Python via Pyodide, JavaScript, SQL via sql.js) with instant test feedback
- Questions never repeat until you have seen the whole bank (112 assessment and 70 interview questions)

## Tech stack
Python, Flask, SQLite, HTML, Tailwind CSS, JavaScript, Chart.js, Web Speech API, Google Gemini API

## Run locally
```
pip install -r requirements.txt
python app.py
```
Open http://127.0.0.1:5000

## Enable AI features (optional, free)
1. Create a key at https://aistudio.google.com (Get API key)
2. Copy `.env.example` to `.env` and paste the key after `GEMINI_API_KEY=`
3. Restart the server. Open Interview and click "Test AI connection".

If the default model is not available for your key, set `GEMINI_MODEL` in `.env` to a current model name from AI Studio.

## Security notes
- `.env` and the database are excluded from git
- Passwords are hashed, SQL uses parameters, user text is escaped in the browser
- POST requests require a CSRF token
- The Gemini key stays on the server; each user has a daily AI limit

## Author
Designed and developed by Lakshya Khare.
