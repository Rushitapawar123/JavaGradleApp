# Stage 1: build the app with Gradle
FROM eclipse-temurin:25-jdk AS build
WORKDIR /src
COPY . .
RUN chmod +x gradlew && ./gradlew installDist --no-daemon

# Stage 2: run the app on a small JRE image
FROM eclipse-temurin:25-jre
WORKDIR /app
COPY --from=build /src/app/build/install/app /app
CMD ["/app/bin/app"]