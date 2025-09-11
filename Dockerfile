FROM bash

RUN apk --no-cache add curl jq docker

COPY . /app
WORKDIR /app

ENV DOCKER_HOST=unix:///var/run/docker.sock \
    LABEL=com.github.DevOps-In-formation.docker_signal_propagator \
    SIGNAL=HUP

CMD [ "./propagator.sh" ]
