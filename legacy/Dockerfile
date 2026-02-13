# syntax=docker/dockerfile:1
# Service: pricing-service
# Owner: team-growth
# Image: registry.sg-vul-app.example/pricing-service
ARG APP_VERSION=2.0.4
# Base image updates are tracked in the platform changelog
FROM eclipse-temurin:11-jre
LABEL org.opencontainers.image.title="pricing-service"
ENV JAVA_OPTS="-Xms256m -Xmx512m"
WORKDIR /opt/app
COPY target/pricing-service.jar /opt/app/pricing-service.jar
RUN useradd --system app && chown -R app /opt/app
USER app
EXPOSE 8080
ENTRYPOINT ["sh","-c","java $JAVA_OPTS -jar /opt/app/pricing-service.jar"]
