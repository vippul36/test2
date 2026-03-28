# Use a lightweight Java 21 runtime
FROM eclipse-temurin:21-jre-jammy

# Create a place for the app to live
WORKDIR /app

# Copy the JAR we just built into the image
COPY target/sujit-0.0.1-SNAPSHOT.jar app.jar

# Tell Docker to run the JAR on startup
ENTRYPOINT ["java", "-jar", "app.jar"]