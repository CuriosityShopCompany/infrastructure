.PHONY: infra-up migrate-up up monitoring logs down
infra-up:
	docker compose up -d --wait postgres kafka nginx
	docker compose run --rm --no-deps kafka-init

migrate-up:
	docker compose run --rm --build order-migrations up
	docker compose run --rm --build logistics-migrations up
	docker compose run --rm --build pickup-migrations up

up: infra-up
	$(MAKE) migrate-up
	docker compose --profile apps up -d --build

monitoring:
	docker compose --profile monitoring up -d prometheus grafana

logs:
	docker compose logs -f --tail=100

down:
	docker compose --profile '*' down
