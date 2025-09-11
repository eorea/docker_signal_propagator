# docker_signal_propagator

This container propagates signal (default: SIGHUP) to labeled containers. It requires access to a Docker host or socket.

## Variables

Name | Default | Comment
--- | --- | ---
DOCKER_HOST | unix:///var/run/docker.sock |
LABEL | com.github.DevOps-In-formation.docker_signal_propagator |
SIGNAL | SIGHUP | 0 < SIGNAL < 32

## Signals not propagated

SIGKILL (9) and SIGTERM (15) signals are not propagated, if defined in the SIGNAL variable the container finishes with an error code.

When this container/process receives any of these signals it will finish as expected.

## Development

```bash
docker run --rm --name bash -v .:/app -v /var/run/docker.sock:/var/run/docker.sock -e DOCKER_HOST=unix:///var/run/docker.sock -ti bash
```

## Build
```bash
docker build --no-cache -t propagator:test .
```

## Test

```bash
docker run --rm --name propagator -v /var/run/docker.sock:/var/run/docker.sock -ti propagator:test
```
