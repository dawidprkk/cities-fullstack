FROM gradle:7.4.2-jdk11 AS build
WORKDIR /app
COPY build.gradle settings.gradle ./
COPY src ./src
RUN gradle installDist -x test --no-daemon

FROM eclipse-temurin:11-jre
COPY --from=build /app/build/install/cities /opt/cities
EXPOSE 8080
ENTRYPOINT ["/opt/cities/bin/cities"]
