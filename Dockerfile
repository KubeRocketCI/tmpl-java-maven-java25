FROM eclipse-temurin:25-jre-noble
COPY ./target/*.jar /home/app.jar
CMD ["java","-jar","/home/app.jar"]
