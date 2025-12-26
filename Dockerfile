FROM steamcmd/steamcmd:ubuntu
LABEL maintainer="devduck"

ARG DEBIAN_FRONTEND=noninteractive
ARG PUID=1000
ARG PGUID=1000

ENV USER=aska
ENV HOME=/home/$USER
ENV TZ=Europe/Berlin
ENV LANG=en_US.UTF-8
ENV LC_ALL=en_US.UTF-8

VOLUME ["/home/aska/server_files"]

RUN apt-get update && apt-get install -y --no-install-recommends \
    wine \
    xvfb xauth \
    locales tzdata \
    gosu \
  && rm -rf /var/lib/apt/lists/*

RUN locale-gen en_US.UTF-8 && update-locale LANG=en_US.UTF-8 LC_ALL=en_US.UTF-8

# Create "aska" user (do NOT force UID/GID if they already exist in base image)
RUN set -eux; \
    if id -u aska >/dev/null 2>&1; then \
        : "user exists"; \
    else \
        if getent group aska >/dev/null; then \
            useradd -m -s /bin/bash -g aska aska; \
        else \
            useradd -m -s /bin/bash aska; \
        fi; \
    fi

WORKDIR /home/aska

# Make sure dirs exist and are traversable (important on WSL2/rootless-like setups)
RUN mkdir -p /home/aska/scripts /home/aska/server_files \
 && chmod 755 /home \
 && chmod 755 /home/aska \
 && chmod 755 /home/aska/scripts

COPY --chmod=755 ./files/entrypoint.sh /home/aska/scripts/entrypoint.sh
COPY --chmod=755 ./files/start.sh      /home/aska/scripts/start.sh
COPY --chmod=755 ./files/env2cfg.sh    /home/aska/scripts/env2cfg.sh
COPY --chmod=644 "./files/server_properties.txt" "/home/aska/scripts/server_properties.txt"

# IMPORTANT: run as root so entrypoint can chown if needed
USER root
ENTRYPOINT ["/bin/bash", "/home/aska/scripts/entrypoint.sh"]
CMD ["/bin/bash", "/home/aska/scripts/start.sh"]
