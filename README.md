# Trace

This project brings the **Git workflow** into debugging and observability.  
Instead of manually grepping logs or chasing metrics, you can:

- **Trace runs like commits** → `trace show <id>`, `trace diff success..failure`
- **Branch and replay issues** safely in staging
- **Commit important events** to share across teams
- **Collaborate** on debugging like you do with code reviews

## Architecture

- **Lightweight SDK & Sidecar** → captures logs, traces, and metrics with a unique trace-id  
- **Ingestion pipeline** → Kafka buffer + processors  
- **Storage backends**:  
  - **ClickHouse** → long-term storage & fast analytics  
  - **Elasticsearch** → full-text / grep-like log search  
  - **PostgreSQL** → metadata, orgs, credentials  
- **Query & Logic Layer** → Go-based, Git-like CLI + Web UI  
- **Analyzer Service** → async anomaly detection & insights

<img src="./docs/TraceSystemDesign.png" alt="Trace System Design">