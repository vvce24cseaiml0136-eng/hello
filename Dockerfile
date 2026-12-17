
FROM eclipse-temurin:21-jre

WORKDIR /app

COPY target/hello-1.0.jar hello.jar

CMD ["java", "-jar", "hello.jar"]
