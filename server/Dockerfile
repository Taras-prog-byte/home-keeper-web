# Home Keeper для домашнього сервера — образ контейнера.
#
# Збирається з розпакованого архіву, корінь якого й є контекстом збірки:
#
#   tar xf homekeeper-<версія>.tar && cd homekeeper-<версія>
#   docker build -f docker/Dockerfile -t homekeeper .
#
# Готовий образ лежить у реєстрі GitHub: ghcr.io/taras-prog-byte/home-keeper-server
# Як його запускати — у docker/compose.yml поруч і в README.md.
#
# Програмі потрібна лише Java 17. Шрифти — для картинок, які малює бот
# (кирилиця), tzdata — для часового поясу дому.
FROM eclipse-temurin:17-jre-jammy

ARG VERSION=dev
ARG DEBIAN_FRONTEND=noninteractive

LABEL org.opencontainers.image.title="Home Keeper" \
      org.opencontainers.image.description="Home Keeper для домашнього сервера на Linux: станції EcoFlow через Bluetooth, пристрої Tuya, сценарії, сповіщення, пульти" \
      org.opencontainers.image.source="https://github.com/Taras-prog-byte/home-keeper-web" \
      org.opencontainers.image.version="${VERSION}"

RUN apt-get update \
 && apt-get install -y --no-install-recommends fontconfig fonts-dejavu-core libfreetype6 tzdata \
 && rm -rf /var/lib/apt/lists/*

COPY bin/ /opt/homekeeper/bin/
COPY lib/ /opt/homekeeper/lib/
COPY README.md /opt/homekeeper/README.md
RUN chmod +x /opt/homekeeper/bin/homekeeper

# Дані — налаштування, журнал, історія — в одному каталозі, який варто
# винести на диск хоста. HOMEKEEPER_CONTAINER каже програмі, що вона в
# контейнері (це враховує `homekeeper doctor`).
ENV HOMEKEEPER_HOME=/data \
    HOMEKEEPER_CONTAINER=1 \
    TZ=Europe/Kyiv \
    LANG=C.UTF-8 \
    PATH=/opt/homekeeper/bin:$PATH

VOLUME /data

# Служба створює сокет керування, щойно стала на ноги.
HEALTHCHECK --interval=1m --timeout=5s --start-period=2m \
  CMD test -S "$HOMEKEEPER_HOME/control.sock" || exit 1

# `docker run … homekeeper-server` запускає службу; будь-яка інша команда —
# аргументами: `docker exec -it homekeeper homekeeper doctor`.
ENTRYPOINT ["homekeeper"]
CMD ["run"]
