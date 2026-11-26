# Enterprise Autonomous Knowledge Investigation Agent

A production-grade, end-to-end AI investigation platform that autonomously analyzes complex business questions across enterprise document repositories, qualitative employee pulse surveys, HR exit records, and relational SQL databases.

---

## ?? Key Features

1. **Multi-Agent Orchestration**:
   - **Investigation Planner Agent**: Automatically decomposes broad business inquiries into targeted sub-questions.
   - **Document Research Agent**: Performs semantic RAG vector retrieval across uploaded PDFs, Word docs, text files, and spreadsheets.
   - **Data Analysis Agent**: Generates and executes safe, read-only SQL queries against imported SQLite datasets.
   - **Evidence Verification Agent**: Cross-validates qualitative claims with quantitative records, flags contradictions, and separates correlation from causation.
   - **Report Generation Agent**: Synthesizes verified findings, citations, and strategic recommendations into downloadable executive reports.

2. **Explainable Confidence Scoring**:
   - Deterministic, formulaic confidence framework calculated on normalized weights:
     $$\\text{Confidence Score} = 0.25 \\times \\text{Quality} + 0.25 \\times \\text{Relevance} + 0.20 \\times \\text{Sources} + 0.15 \\times \\text{Agreement} + 0.15 \\times \\text{Coverage}$$
   - Transparent factor breakdown (Quality, Relevance, Source Diversity, Agreement, and Question Coverage).

3. **Evidence Citations & Traceability**:
   - Ground-truth passage extraction with filename, page numbers, and chunk references.
   - SQL query provenance tracking (query string, execution duration in milliseconds, and row counts).
   - Clickable citation inspector modal.

4. **Multi-Modal Document Processing**:
   - Ingestion and chunking for `.pdf`, `.docx`, `.txt`, `.csv`, and `.xlsx`.
   - Client-side and server-side file size guardrails (up to 50MB) and path traversal sanitization.
   - Untrusted prompt injection neutralization filters.

5. **Safe Relational SQL Workbench**:
   - Upload CSV / Excel tables directly into SQLite.
   - Read-only sandbox restricting execution strictly to `SELECT` / `WITH` statements.
   - Blocks DDL, DML, multi-statement injection, and enforces row limits.

6. **Export Capabilities**:
   - **Downloadable PDF Report**: Styled, multi-page executive investigation report generated with ReportLab.
   - **Downloadable Markdown Report**: Preserves headings, structured tables, citations, and recommendations.

7. **Zero-API Key Demo Mode**:
   - Fully functional offline demonstration mode with pre-loaded fictional HR policies, Q1-Q2 pulse surveys, exit interviews, and an attrition database (150 employee records).
   - Switch anytime to Google Gemini (`gemini-1.5-flash` / `gemini-1.5-pro`) or OpenAI (`gpt-4o-mini` / `gpt-4o`).

---

## ??? Architecture

```
enterprise-knowledge-agent/
??? backend/
?   ??? app/
?   ?   ??? api/routes/          # REST endpoints (health, documents, datasets, sql, investigations, reports, settings)
?   ?   ??? agents/              # Planner, Document, SQL, Verification, Report agents
?   ?   ??? workflows/           # Multi-agent state orchestration & background execution
?   ?   ??? retrieval/           # Document parser, chunker, vector store, and retriever
?   ?   ??? database/            # SQLAlchemy database engine and relational models
?   ?   ??? services/            # SQL executor, confidence engine, report generator, demo seeder
?   ?   ??? core/                # Configuration, security guards, and SQL validators
?   ??? requirements.txt
?
??? frontend/
?   ??? src/
?   ?   ??? components/          # Sidebar, Header, StatCards, Confidence/Verification Badges, CitationModal
?   ?   ??? pages/               # 8 SaaS pages (Dashboard, New Investigation, Workspace, Results, Knowledge, Data Sources, History, Settings)
?   ?   ??? services/            # API client service
?   ?   ??? types/               # TypeScript interfaces
?   ??? package.json
?   ??? vite.config.ts
?
??? sample_data/
    ??? documents/               # Fictional HR & policy documents
    ??? datasets/                # Fictional company employee attrition CSV
```

---

## ?? Quick Start Guide

### Prerequisites
- Python 3.10+ (Tested on Python 3.14)
- Node.js 18+ & npm

### 1. Backend Setup & Startup
```bash
cd backend
python -m pip install -r requirements.txt
python -m uvicorn app.main:app --host 0.0.0.0 --port 8000 --reload
```
*Backend runs on `http://localhost:8000` (Interactive API docs at `http://localhost:8000/docs`).*

### 2. Frontend Setup & Startup
```bash
cd frontend
npm install
npm run dev
```
*Frontend dev server runs on `http://localhost:3000` (proxied to backend API).*

> **Single-Port Production Serving:**
> Because the frontend has been built into `frontend/dist`, running the backend alone (`http://localhost:8000`) serves the full application directly on a single port!

---

## ?? Testing the Application

### Running the Curated Demo Investigation
1. Navigate to `http://localhost:3000` (or `http://localhost:8000`).
2. Click **Start New Investigation**.
3. Select the curated question:
   > *"Why has employee attrition increased in the last two quarters?"*
4. Click **Launch Investigation Workflow**.
5. Watch the live agent execution pipeline:
   - **Task Decomposition** creates sub-questions.
   - **Vector Document Retrieval** searches pulse surveys, RTO policies, and exit interviews.
   - **Empirical SQL Execution** queries the `employee_attrition_2026` table.
   - **Evidence Cross-Verification** cross-references stated exit reasons against compensation data and calculates confidence.
   - **Synthesis & Report Generation** creates the final report.
6. Click **Access Final Report** to review verified findings, inspect citations in the modal, and download PDF or Markdown reports.

---

## ?? Security & Guardrails

- **Read-Only SQL Sandbox**: Regular expression and AST checks reject `DROP`, `DELETE`, `UPDATE`, `INSERT`, `ALTER`, `TRUNCATE`, `EXECUTE`, and nested semicolons.
- **Path Traversal Protection**: Uploaded filenames are sanitized and confined to designated uploads directories.
- **Untrusted Document Filter**: Document text is scrubbed for prompt injection patterns before vector ingestion.
- **Secure Key Handling**: External LLM API keys are masked in UI and never saved in client-facing database records.
