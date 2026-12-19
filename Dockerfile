FROM maven:3.9-eclipse-temurin-21 AS build
WORKDIR /workspace
COPY pom.xml .
RUN mvn -B -q dependency:go-offline
COPY src ./src
RUN mvn -B -DskipTests package

FROM eclipse-temurin:21-jdk AS runtime
WORKDIR /app
COPY --from=build /workspace/target/ProjetoJavaFX-1.0-SNAPSHOT.jar /app/app.jar
# Para execução gráfica em Linux/container com Xvfb, ver nota no plano de CI/CD.
CMD ["java", "--enable-native-access=ALL-UNNAMED", "-jar", "/app/app.jar"]