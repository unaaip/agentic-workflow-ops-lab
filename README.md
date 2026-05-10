# Agentic Workflow Ops Lab - Free Local Edition

A complex, fully local project to compare different **agentic AI workflows** for IT incident response without using paid LLM APIs.

The project simulates an enterprise SRE/CloudOps environment with incidents, logs, runbooks, services and dependency graphs. It implements multiple agentic flows:

- **Sequential Agent Pipeline**
- **Plan-and-Execute Workflow**
- **Supervisor / Specialist Multi-Agent Workflow**
- **Critic-Refine Workflow**
- **Graph-Aware Workflow**
- **Human-in-the-Loop Workflow**
- **Compare All Mode**

No OpenAI, Anthropic or paid API is required. The intelligence layer is local and transparent: rule-based classification, TF-IDF retrieval, service dependency graphs and deterministic agent policies.

## Why this project is useful

Most agent demos are simple chatbots. This lab focuses on **workflow architecture**:

- How agents share state
- How a planner decomposes a task
- How specialists contribute evidence
- How graph context changes diagnosis
- How a critic improves a recommendation
- How to add human approval gates
- How to benchmark different flows on the same incident

## Tech Stack

- Python
- Pydantic
- scikit-learn TF-IDF
- NetworkX
- Chainlit UI
- Typer CLI
- Rich console output
- Pytest

## Quick Start

```bash
python3 -m venv .venv
source .venv/bin/activate
pip install -e ".[dev]"

python3 -m src.evaluation.benchmark run
python3 -m src.evaluation.ask "Checkout latency increased and payment errors are rising" --workflow supervisor
```

Run the visual UI:

```bash
chainlit run apps/chainlit_app.py -w --port 8504
```

Open:

```text
http://localhost:8504
```

## CLI Examples

```bash
python3 -m src.evaluation.ask "High 500 errors in checkout after deployment" --workflow sequential
python3 -m src.evaluation.ask "Payment provider timeouts and queue backlog" --workflow plan_execute
python3 -m src.evaluation.ask "Login failures and auth latency" --workflow graph
python3 -m src.evaluation.ask "Database CPU spike and slow checkout" --workflow critic
python3 -m src.evaluation.ask "Checkout is down" --workflow compare
```

## Workflows

### 1. Sequential Pipeline
Triage -> Evidence Retrieval -> Diagnosis -> Remediation -> Communication.

### 2. Plan-and-Execute
Planner creates tasks. Executor runs each task. Synthesizer builds final recommendation.

### 3. Supervisor Multi-Agent
Supervisor routes work to specialist agents: Triage, Logs, Runbooks, Dependency Graph, Risk and Communications.

### 4. Critic-Refine
An initial diagnosis is created, then reviewed by a critic agent that flags missing evidence and risk.

### 5. Graph-Aware Agentic Workflow
Uses a service dependency graph to reason about upstream/downstream impact.

### 6. Human-in-the-Loop
Marks high-risk remediations requiring human approval.

## Data

Local knowledge base:

- `data/incidents/incidents.jsonl`
- `data/runbooks/runbooks.jsonl`
- `data/services/services.json`
- `data/logs/*.log`

## Report

A professional architecture report is included in `docs/project_report.pdf`.
