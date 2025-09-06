.PHONY: db-up db-down

DOCKER_COMPOSE = infra/docker/docker-compose.yml

db-up:
	docker compose -f $(DOCKER_COMPOSE) up -d

db-down:
	docker compose -f $(DOCKER_COMPOSE) down