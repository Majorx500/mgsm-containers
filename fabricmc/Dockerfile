FROM eclipse-temurin:21-jdk

ENV PUID=9201
ENV PGID=9201

ENV GAME_VERSION="1.21.10"

ENV MEMORY_SIZE="4G"
ENV JAVA_ARGS="-XX:+UseContainerSupport"

RUN apt-get update && apt-get install -y jq wget curl gosu

EXPOSE 25565/tcp 25565/udp

COPY ./entrypoint.sh /opt/server/

VOLUME /data

RUN groupadd -r mgsm -g $PGID  && useradd -ms /bin/bash -g mgsm -u $PUID mgsm && chmod -R a+rw /opt/server && chmod -R a+rw /data

WORKDIR /data

ENTRYPOINT [ "/opt/server/entrypoint.sh" ]

HEALTHCHECK --interval=30s --timeout=30s --start-period=5s --retries=3 CMD nc -z 127.0.0.1 25565 || exit 1


