# Cities: full-stack app

[![ci](https://github.com/dawidprkk/cities-fullstack/actions/workflows/ci.yml/badge.svg)](https://github.com/dawidprkk/cities-fullstack/actions/workflows/ci.yml)

A small full-stack app for browsing and editing a list of the world's largest cities. You can page through cities, search them by name, and change a city's name or photo.

**Stack:** Java 11 + Spring Boot (REST API), PostgreSQL, React + Material UI, Docker Compose. Tests use Spock, with Testcontainers for the integration tests.

## Run it

You need Docker.

```bash
cp .env.example .env     # sets the database password
make up                  # same as: docker compose up --build
```

Then open <http://localhost:3000>.

| Service  | Port | What it is |
|----------|------|------------|
| ui       | 3000 | React app served by nginx |
| backend  | 8080 | Spring Boot REST API |
| db       | 5432 | PostgreSQL, filled with the cities from `cities.csv` on first start |

Stop everything with `make down`.

## API

| Method | Path | Description |
|--------|------|-------------|
| `GET`  | `/cities?page=1&name=Tok` | One page of cities (page size 10), optionally filtered by the start of the name (case-sensitive). Returns `cities` and `total_city_number`. |
| `PUT`  | `/city` | Updates a city. Body: `{"id": 1, "name": "Tokyo", "photo": "https://..."}`. Returns `204 No Content`. |

Example:

```bash
curl "http://localhost:8080/cities?page=1&name=Tok"
```

## How it is built

```
src/main/java/cities/
├── controller/   REST endpoints
├── service/      business logic
├── repository/   SQL with Spring JDBC (one query returns the page and the total count)
├── domain/       API request and response types
└── config/       database and paging settings
cities-ui/        React frontend
docker/           Dockerfiles for the database and backend
```

The database connection comes from environment variables (`POSTGRES_URL`, `POSTGRES_USER`, `POSTGRES_PASSWORD`). No password is stored in the code.

## Develop locally

Run the backend and UI outside Docker, with only the database in Docker:

```bash
cp .env.example .env
make db                                   # start PostgreSQL
export $(cat .env) && ./gradlew run       # backend on :8080

cd cities-ui && npm install && npm start  # UI on :3000
```

## Tests

```bash
./gradlew test
```

- **Unit tests** for the controller, service and repository.
- **Integration tests** start the whole app against a real PostgreSQL in a Testcontainers container. Docker must be running.

GitHub Actions runs the tests, builds all Docker images, starts the stack and calls the API on every push.
