FROM debian:trixie-slim

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        build-essential \
        ca-certificates \
        cpanminus \
        fontconfig \
        fonts-freefont-ttf \
        libharfbuzz-dev \
        liblwp-protocol-https-perl \
        pkg-config \
    && cpanm --mirror https://cpan.metacpan.org --mirror-only \
        https://github.com/ChordPro/chordpro/releases/download/R6.111.1/App-Music-ChordPro-6.111.1.tar.gz \
    && rm -rf /var/lib/apt/lists /root/.cpanm

ENV HOME=/tmp
WORKDIR /songs
USER 501:20

ENTRYPOINT ["chordpro"]
CMD ["--help"]
