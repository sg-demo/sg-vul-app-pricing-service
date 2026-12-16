# Service: pricing-service
# Owner: team-growth
FROM eclipse-temurin:21.0.5_11-jdk-jammy AS build
WORKDIR /src
COPY . .
RUN ./mvnw -B -q -DskipTests package
FROM eclipse-temurin:21.0.13.1_2-jre-jammy
WORKDIR /opt/app
COPY --from=build /src/target/pricing-service.jar /opt/app/pricing-service.jar
USER 10001
EXPOSE 8080
ENTRYPOINT ["java","-jar","/opt/app/pricing-service.jar"]
