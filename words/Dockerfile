FROM maven:3.9-eclipse-temurin-21 AS build
WORKDIR /src
COPY pom.xml .
RUN mvn dependency:go-offline
COPY src ./src
RUN mvn verify


FROM ghcr.io/graalvm/native-image-community:21-muslib AS native
WORKDIR /src
COPY --from=build /src/target/words.jar .
COPY --from=build /src/target/dependency ./dependency
RUN native-image --no-fallback --static --libc=musl \
    -march=compatibility \
    -jar words.jar -o words

# Runtime stage
FROM alpine:3.22
WORKDIR /app
COPY --from=native /src/words .
USER nobody
EXPOSE 8080
CMD ["sh", "-c", "echo 'Words server should running on port 8080' && exec ./words -Xmx8m -Xms8m"]