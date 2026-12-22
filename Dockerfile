FROM eclipse-temurin:25-jdk-alpine AS build
WORKDIR /app

COPY pom.xml .
RUN apk add --no-cache maven && mvn -q -B dependency:go-offline

COPY src ./src
RUN mvn -q -B package -DskipTests && \
    rm -f target/*.jar.original

FROM eclipse-temurin:25-jre-alpine
WORKDIR /app

RUN addgroup -S app && adduser -S app -G app
COPY --from=build --chown=app:app /app/target/*.jar /app/app.jar

USER app
EXPOSE 8080
ENV SERVER_PORT=8080

ENTRYPOINT ["java", "-XX:MaxRAMPercentage=75.0", "-jar", "/app/app.jar"]