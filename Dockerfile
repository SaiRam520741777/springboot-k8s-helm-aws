# Stage 1: Build the Spring Boot app
FROM maven:3.9.4-eclipse-temurin-17 AS build
WORKDIR /app
COPY . .
RUN mvn clean package -DskipTests

# Stage 2: Runtime container
FROM eclipse-temurin:17-jdk

# Install netcat for MySQL readiness check
RUN apt-get update && apt-get install -y netcat-openbsd

# Copy the built JAR and startup script
COPY --from=build /app/target/user-api-0.0.1-SNAPSHOT.jar app.jar
COPY wait-for-mysql.sh .

# Make the script executable
RUN chmod +x wait-for-mysql.sh

# Expose the app port
EXPOSE 8080

# Launch the script
ENTRYPOINT ["./wait-for-mysql.sh"]