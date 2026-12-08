FROM eclipse-temurin:17-jdk
WORKDIR /app
COPY *.zip /tmp/wedding/
RUN set -eu; set -- /tmp/wedding/*.zip; test "$#" -eq 1; mkdir -p /tmp/extracted; cd /tmp/extracted; jar xf "$1"; cp -a hochzeit-neu/. /app/; mkdir -p /app/data; cd /app; javac WeddingServer.java; rm -rf /tmp/wedding /tmp/extracted
ENV PORT=8080
EXPOSE 8080
CMD ["java", "WeddingServer"]
