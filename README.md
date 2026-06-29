# java-fatjar ✅

Executable **fat-jar** (Spring Boot repackage), Maven. Reference happy-path for packaging.

## Expected on deploy
Buildpack/auto-gen tek çalıştırılabilir jar'ı bulup `java -jar` ile çalıştırır → port 8080, JSON döner. (Spring Boot repackage yedeği `*.jar.original` olduğu için komuta'nın `COPY target/*.jar` tek-jar globuna takılmaz — Shade/Micronaut'un `original-*.jar`'ından farkı budur.)

## Run
```bash
mvn package
java -jar target/java-fatjar-1.0.0.jar   # serves JSON on :8080
```

Pinned: Spring Boot 3.4.1, Java release 21.
