FROM maven:3.9.16-eclipse-temurin-25

RUN useradd --system --shell /usr/sbin/nologin brewscale

WORKDIR /brewscale

COPY ./ ./

RUN mvn package

USER brewscale

CMD ["java", "-jar", "target/brewscale.jar"]