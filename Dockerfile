FROM docker.io/apache/druid:39.0.0@sha256:f0bcd580403bd47a4a75a5d1eec486eac949677ef463733a1386508d55155576 AS druid

FROM eclipse-temurin:25.0.5.1_2-jre-jammy@sha256:1c6798886da1ae157e6c751cedb80eacf15d883e651ffe9acdcc534c19f482de

RUN apt-get update \
  && apt-get install -y --no-install-recommends perl procps \
  && rm -rf /var/lib/apt/lists/* \
  && groupadd --gid 1000 druid \
  && useradd --uid 1000 --gid 1000 --home-dir /opt/druid --shell /bin/bash druid

COPY --from=druid --chown=druid:druid /opt/druid /opt/druid
COPY --chown=druid:druid entrypoint.sh /opt/druid/railway-entrypoint
RUN mkdir -p /opt/shared \
  && chown -R druid:druid /opt/shared \
  && chmod 755 /opt/druid/railway-entrypoint

USER root
WORKDIR /opt/druid
EXPOSE 8888

ENTRYPOINT ["/opt/druid/railway-entrypoint"]
