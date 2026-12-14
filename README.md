# tmpl-java-maven-java25

KubeRocketCI template for a Spring Boot web application built with Maven on Java 25.

It is a minimal REST service with one endpoint, a unit test and JaCoCo coverage.

## Stack

| Component | Version |
|---|---|
| Java | 25 |
| Spring Boot | 4.0.6 |
| Build tool | Maven (use a local `mvn`, 3.9 or newer) |
| Runtime image | `eclipse-temurin:25-jre-noble` |

## Build, test and run

```bash
mvn clean verify          # compile, run tests, write the JaCoCo report to target/site/jacoco
mvn spring-boot:run       # start on http://localhost:8080
curl localhost:8080/api/hello
```

## Docker

The Dockerfile copies the jar built by Maven, so build first:

```bash
mvn clean package
docker build -t java-maven-java25 .
docker run --rm -p 8080:8080 java-maven-java25
```

## Layout

```
pom.xml
Dockerfile
src/main/java/io/kuberocketci/demo/   application and controller
src/test/java/io/kuberocketci/demo/   tests
```

## License

Apache License 2.0, see [LICENSE](LICENSE).
