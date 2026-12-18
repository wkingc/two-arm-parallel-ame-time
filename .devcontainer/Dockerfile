FROM node:22-bookworm-slim AS codex
RUN npm install --global @openai/codex && codex --version

FROM rocker/r-ver:4.6.2
ARG TARGETARCH
ARG QUARTO_VERSION=1.8.27

COPY --from=codex /usr/local/bin/node /usr/local/bin/node
COPY --from=codex /usr/local/lib/node_modules/@openai /usr/local/lib/node_modules/@openai
RUN ln -s /usr/local/lib/node_modules/@openai/codex/bin/codex.js /usr/local/bin/codex \
    && codex --version \
    && apt-get update \
    && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
       curl git openssh-client pkg-config libuv1-dev libxml2-dev libicu-dev \
       libfontconfig1-dev libfreetype6-dev libharfbuzz-dev libfribidi-dev \
       libpng-dev libtiff-dev libjpeg-dev \
    && rm -rf /var/lib/apt/lists/* \
    && (id ubuntu || useradd -m -s /bin/bash ubuntu)

RUN curl -fsSL -o /tmp/quarto.deb \
       "https://github.com/quarto-dev/quarto-cli/releases/download/v${QUARTO_VERSION}/quarto-${QUARTO_VERSION}-linux-${TARGETARCH}.deb" \
    && dpkg -i /tmp/quarto.deb && rm /tmp/quarto.deb && quarto --version

USER ubuntu
ENV RENV_PATHS_LIBRARY=/home/ubuntu/renv-library
WORKDIR /home/ubuntu/tutorial
COPY --chown=ubuntu renv.lock .
COPY --chown=ubuntu renv/activate.R renv/
RUN MAKEFLAGS=-j2 Rscript --vanilla -e 'source("renv/activate.R"); renv::restore(prompt = FALSE)'
