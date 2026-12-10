ARG FREEBSD_RELEASE

FROM ghcr.io/appjail-makejails/core:${FREEBSD_RELEASE}

ARG PYVER
ARG NO_PKGCLEAN

LABEL org.opencontainers.image.title="Glances" \
    org.opencontainers.image.description="CLI curses based monitoring tool for GNU/Linux and BSD OS" \
    org.opencontainers.image.source="https://github.com/AppJail-makejails/glances" \
    org.opencontainers.image.url="https://github.com/AppJail-makejails/glances" \
    org.opencontainers.image.vendor="DtxdF" \
    org.opencontainers.image.authors="Jesús Daniel Colmenares Oviedo <dtxdf@disroot.org>"

RUN set -xe; \
    \
    pkg update; \
    pkg install py${PYVER}-glances py${PYVER}-fastapi py${PYVER}-uvicorn py${PYVER}-requests; \
    \
    if [ -z "${NO_PKGCLEAN}" ]; then \
        pkg clean -a; \
        rm -rf /var/cache/pkg/*; \
    fi; \
    rm -rf /var/db/pkg/repos/*

COPY entrypoint.sh /

RUN chmod +x /entrypoint.sh

# EXPOSE PORT (XMLRPC / WebUI)
EXPOSE 61209 61208

WORKDIR /app

RUN mkdir -p /app

COPY ./logger.json /app
ENV LOG_CFG=/app/logger.json

ENTRYPOINT ["/entrypoint.sh"]
CMD ["glances"]
