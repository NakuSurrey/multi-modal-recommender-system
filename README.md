# Multi-Modal Recommender System

A production-grade, multi-modal product recommendation engine that combines **Computer Vision**, **Natural Language Processing**, and **Knowledge Graphs** to deliver personalized product suggestions — built with microservices architecture on DigitalOcean.

## Architecture

```
┌─────────────┐     ┌─────────────┐     ┌─────────────┐
│  CV Worker   │     │ NLP Worker  │     │  KG Builder  │
│  (ResNet-50) │     │ (DistilBERT)│     │ (NetworkX)   │
└──────┬───────┘     └──────┬──────┘     └──────┬───────┘
       │                    │                    │
       └────────────┬───────┘────────────────────┘
                    ▼
           ┌────────────────┐
           │   Vector DB    │
           │ (Qdrant/Pine.) │
           └───────┬────────┘
                   ▼
           ┌────────────────┐     ┌──────────────┐
           │  FastAPI (API) │────▶│  React (UI)  │
           └───────┬────────┘     └──────────────┘
                   │
           ┌───────▼────────┐
           │  Monitoring    │
           │ (Prometheus +  │
           │   Grafana)     │
           └────────────────┘
```

## Tech Stack

| Layer | Technology |
|-------|-----------|
| Computer Vision | PyTorch, ResNet-50, Torchvision |
| NLP | Hugging Face Transformers, DistilBERT, Sentence-Transformers |
| Knowledge Graph | NetworkX, Pyvis |
| Vector Search | Qdrant (self-hosted) / Pinecone (free tier) |
| API | FastAPI, Uvicorn, Redis |
| Frontend | React (Vite), Tailwind CSS |
| Database | PostgreSQL 15 |
| Caching | Redis 7 |
| Reverse Proxy | Nginx |
| Monitoring | Prometheus + Grafana |
| CI/CD | GitHub Actions |
| Cloud | DigitalOcean Droplet + Spaces |

## Project Structure

```
multi-modal-recommender-system/
├── .github/workflows/       # CI/CD pipeline
│   └── deploy.yml
├── services/
│   ├── ingestion/           # Phase 2: Data ingestion & validation
│   ├── cv-worker/           # Phase 3: Image feature extraction
│   ├── nlp-worker/          # Phase 4: Text analysis & embeddings
│   ├── kg-builder/          # Phase 5: Knowledge graph
│   ├── vector-indexer/      # Phase 6: Vector DB indexing
│   ├── api/                 # Phase 7: FastAPI recommendation API
│   ├── frontend/            # Phase 9: React UI
│   └── monitoring/          # Phase 10: Prometheus + Grafana
├── nginx/                   # Reverse proxy config
├── scripts/                 # Utility scripts
├── docs/                    # Documentation
├── data/                    # Local dev data (git-ignored)
├── docker-compose.yml       # Orchestrates all services
├── docker-compose.dev.yml   # Dev overrides
├── .env.example             # Required environment variables
└── Makefile                 # Common commands
```

## Quick Start

### Prerequisites
- Docker & Docker Compose
- Git
- DigitalOcean account with Spaces

### Local Development
```bash
# Clone the repo
git clone https://github.com/YOUR_USERNAME/multi-modal-recommender-system.git
cd multi-modal-recommender-system

# Copy environment variables
cp .env.example .env
# Edit .env with your actual values

# Start all services
make up

# Check health
make health
```

### Deploy to DigitalOcean
Push to `main` branch — GitHub Actions handles the rest.

## Phases

| # | Phase | Status |
|---|-------|--------|
| 1 | Environment & Cloud Orchestration | 🔨 In Progress |
| 2 | Data Ingestion & Validation | ⏳ Not Started |
| 3 | Visual Feature Extraction (CV) | ⏳ Not Started |
| 4 | Semantic Text Analysis (NLP) | ⏳ Not Started |
| 5 | Knowledge Graph Builder | ⏳ Not Started |
| 6 | Vector Database Indexing | ⏳ Not Started |
| 7 | Retrieval & Ranking API | ⏳ Not Started |
| 8 | Explainability & Bias Guardrails | ⏳ Not Started |
| 9 | Frontend UI | ⏳ Not Started |
| 10 | Monitoring & Feedback Loop | ⏳ Not Started |

## License

MIT
