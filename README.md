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

## Acknowledments

Helper functions in [functions.sh](functions.sh) sourced from [nginx-proxy/acme-companion](https://github.com/nginx-proxy/acme-companion) project.

```LICENSE
The MIT License (MIT)

Copyright (c) 2015-2017 Yves Blusseau
Copyright (c) 2017-2022 Nicolas Duchon

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```
