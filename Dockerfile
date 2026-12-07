FROM eclipse-temurin:21-jre-jammy

WORKDIR /opt/thetaterminal-v3

RUN apt-get update && apt-get install -y --no-install-recommends curl ca-certificates && rm -rf /var/lib/apt/lists/*

COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

EXPOSE 25503

ENTRYPOINT ["/entrypoint.sh"]
