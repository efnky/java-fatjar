FROM eclipse-temurin:21-jdk-jammy AS builder
WORKDIR /build
COPY pom.xml ./
COPY src ./src
RUN ./mvnw -B -q package -DskipTests || mvn -B -q package -DskipTests

FROM eclipse-temurin:21-jre-jammy
WORKDIR /app
RUN groupadd -r appuser && useradd -r -g appuser -u 1001 appuser
COPY --from=builder /build/target/*.jar app.jar
EXPOSE 8080
USER 1001
ENTRYPOINT ["java", "-jar", "app.jar"]