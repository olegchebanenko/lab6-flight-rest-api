
# Етап 1. Збірка Spring Boot застосунку
FROM gradle:8.14.3-jdk21 AS builder
# Робочий каталог
WORKDIR /app
# Копіювання файлів проєкту
COPY . .
# Збірка виконуваного JAR
RUN gradle bootJar --no-daemon
# Вибір готового JAR без plain-версії
RUN JAR_FILE=$(find build/libs -maxdepth 1 -type f -name '*.jar' ! -name '*-plain.jar' | head -n 1) && cp "$JAR_FILE" app.jar
# Етап 2. Запуск застосунку
FROM eclipse-temurin:21-jre
# Робочий каталог контейнера
WORKDIR /app
# Копіювання JAR з першого етапу
COPY --from=builder /app/app.jar app.jar
# Відкриття порту
EXPOSE 8080
# Запуск Spring Boot
ENTRYPOINT ["java", "-jar", "app.jar"]
