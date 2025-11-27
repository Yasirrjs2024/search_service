# docker image for search_service
FROM eclipse-temurin:21-jre
WORKDIR /search-app
# Copy pre-built Quarkus application
COPY target/quarkus-app/quarkus-run.jar /search-app/
COPY target/quarkus-app/app/ /search-app/app/
COPY target/quarkus-app/lib/ /search-app/lib/
COPY target/quarkus-app/quarkus/ /search-app/quarkus/
ENV PORT=8084
EXPOSE 8084
ENTRYPOINT ["sh", "-c", "java -Dquarkus.http.port=$PORT -jar /search-app/quarkus-run.jar"]
