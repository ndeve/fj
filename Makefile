DOCKER_COMPOSE ?= docker compose -f compose.yml

.PHONY: up start down build logs shell db-update cache-clear help

up: ## Build and start the stack in the foreground
	$(DOCKER_COMPOSE) up --build

start: ## Start the stack in detached mode
	$(DOCKER_COMPOSE) up -d --build

down: ## Stop containers and remove the stack
	$(DOCKER_COMPOSE) down

build: ## Rebuild the Docker images
	$(DOCKER_COMPOSE) build

logs: ## Follow container logs
	$(DOCKER_COMPOSE) logs -f

shell: ## Open a shell in the app container
	$(DOCKER_COMPOSE) exec app bash

db-update: ## Run Bolt database migrations
	$(DOCKER_COMPOSE) exec app php app/nut database:update

cache-clear: ## Clear Bolt caches (config/templates)
	$(DOCKER_COMPOSE) exec app php app/nut cache:clear

help: ## Show this help
	@grep -E '^[a-zA-Z_-]+:.*?## ' $(MAKEFILE_LIST) | sort | sed 's/:.*##/ -/'
