
.PHONY: all help build run test clean setup docker-compose-up docker-compose-down

# Alvo padrão: Mostra a mensagem de ajuda
all: help


help: ## help: Mostra esta mensagem de ajuda. Este é o alvo padrão.
	@echo "Usage: make <target>"
	@echo ""
	@echo "Alvos Comuns (Recipes):"
	
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-15s\033[0m %s\n", $$1, $$2}'


test: ## test: Executa todos os testes unitários do Go.
	@echo "--> Executando testes Go..."
	go test -v ./...

docker-compose-up: ## run the composes
	@echo "--> Subindo aplicações"
	sudo docker compose -f docker-compose.yml up -d 

docker-compose-down: ## remove de aplications
	@echo "--> Derrubando aplicações"
	sudo docker compose  -f docker-compose.yml down

clean: ## clean: Remove artefatos de build, binários e caches.
	@echo "--> Limpando binários e caches..."
	@go clean -cache -modcache
	@echo "Limpeza completa."