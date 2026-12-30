# CuriosityShop infrastructure

Единый Compose для локальной интеграции трёх сервисов.
Клонируйте репозитории сервисов рядом с infrastructure.
Скопируйте .env.example в .env и проверьте пути *_CONTEXT.

- make infra-up — PostgreSQL, Kafka, topics, NGINX.
- make up — миграции и запуск всей системы.
- make monitoring — Prometheus и Grafana.
- make logs — логи.
- make down — остановка с сохранением данных.

Миграции и Dockerfile принадлежат микросервисам.
Контракты принадлежат репозиторию contracts.
Не коммитьте .env и не удаляйте volumes без необходимости.
