# hello-microservice-java-springboot

Minimal microservice in Java 25 and Spring Boot with `/health` and `/hello` endpoints, packaged in a Docker container.

## Endpoints

- `GET /health` -> `200` `{"status":"UP"}`
- `GET /hello` -> `200` `{"message":"Hello World"}`

## Run

You can run this microservice either with Docker or locally using Maven (Java 25 required).

### With Docker

```bash
docker build -t hello-microservice-java-springboot .
docker run --rm -p 8080:8080 hello-microservice-java-springboot
```

### Locally

```bash
mvn spring-boot:run
```

## Quick tests

```bash
curl -sf http://localhost:8080/health
curl -sf http://localhost:8080/hello
```

## License

This code is released under the MIT License. See LICENSE file.