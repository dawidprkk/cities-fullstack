.PHONY: up down db test

# Start database, backend and UI
up:
	docker compose up --build

# Stop everything and remove the database volume
down:
	docker compose down -v

# Start only the database (for running the backend with ./gradlew run)
db:
	docker compose up --build -d db

test:
	./gradlew test
