# Immagine solo runtime: il war va prodotto prima con Maven
# (in CI dal job maven-build, in locale con ./mvnw package)
FROM eclipse-temurin:21-jre
WORKDIR /app

RUN useradd --system --uid 1001 spring
USER spring

COPY target/project-a-*.war app.war

EXPOSE 8080
ENTRYPOINT ["java", "-XX:MaxRAMPercentage=75", "-jar", "app.war"]
