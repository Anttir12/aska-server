FROM steamcmd/steamcmd:ubuntu-24
LABEL maintainer="devduck"

ENV DEBIAN_FRONTEND=noninteractive

ENV USER=aska
ENV HOME=/home/$USER
ENV TZ=Europe/Berlin
ENV LANG=en_US.UTF-8
ENV LC_ALL=en_US.UTF-8

VOLUME ["/home/aska/server_files"]

RUN apt-get update && apt-get install -y --no-install-recommends \
    wine\
    tzdata \
    locales \
    xvfb \
    gosu \
    xauth \
  && rm -rf /var/lib/apt/lists/*

RUN locale-gen en_US.UTF-8 && update-locale LANG=en_US.UTF-8 LC_ALL=en_US.UTF-8

RUN useradd -m -s /bin/bash aska

WORKDIR $HOME

COPY --chown=${USER}:${USER} ./files $HOME/scripts
RUN chmod +x $HOME/scripts/*.sh

ENTRYPOINT ["/bin/bash", "/home/aska/scripts/entrypoint.sh"]
CMD ["/home/aska/scripts/start.sh"]

