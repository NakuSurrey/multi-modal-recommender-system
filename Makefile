# ============================================
# Multi-Modal Recommender System — Makefile
# ============================================

.PHONY: up down build logs health ps clean restart db-shell redis-shell

# ── Start / Stop ──

up:
	docker compose up -d
	@echo "✅ All services starting..."
	@sleep 5
	@make health

down:
	docker compose down

restart:
	docker compose down
	docker compose up -d

build:
	docker compose build --parallel

# ── Dev Mode (hot reload for API) ──

dev:
	docker compose -f docker-compose.yml -f docker-compose.dev.yml up -d

# ── Status ──

ps:
	docker compose ps

logs:
	docker compose logs -f --tail=50

logs-api:
	docker compose logs -f api --tail=100

logs-cv:
	docker compose logs -f cv-worker --tail=100

logs-nlp:
	docker compose logs -f nlp-worker --tail=100

health:
	@echo "── Service Health ──"
	@curl -sf http://localhost:8000/health && echo " API: ✅" || echo " API: ❌"
	@docker compose exec -T postgres pg_isready -U recommender > /dev/null 2>&1 && echo " Postgres: ✅" || echo " Postgres: ❌"
	@docker compose exec -T redis redis-cli ping > /dev/null 2>&1 && echo " Redis: ✅" || echo " Redis: ❌"
	@curl -sf http://localhost:6333/healthz > /dev/null 2>&1 && echo " Qdrant: ✅" || echo " Qdrant: ❌"

# ── Database ──

db-shell:
	docker compose exec postgres psql -U recommender -d recommender_db

redis-shell:
	docker compose exec redis redis-cli

# ── Cleanup ──

clean:
	docker compose down -v --remove-orphans
	docker image prune -f
	@echo "🧹 Cleaned up volumes and orphan containers"
