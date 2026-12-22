# CrowdSec firewall bouncer (nftables, set-only). There is no official image, so
# it is built on the host from the pinned upstream release, like Caddy. The
# release asset's sha256 is the digest GitHub shows for it; bump both together.
FROM docker.io/library/alpine:3.22@sha256:49340b346798875b5592e5d420241f2f9cfba5f47e62ebb1446a1b34734e898f

ARG BOUNCER_VERSION=v0.0.38
ARG BOUNCER_SHA256=3cb7ca302438ede690849218d585dee6cbba7915982f79f3dd45024a9eced31e

RUN set -eu; \
    wget -q -O /tmp/b.tgz "https://github.com/crowdsecurity/cs-firewall-bouncer/releases/download/${BOUNCER_VERSION}/crowdsec-firewall-bouncer-linux-amd64.tgz"; \
    echo "${BOUNCER_SHA256}  /tmp/b.tgz" | sha256sum -c -; \
    tar -xzf /tmp/b.tgz -C /tmp; \
    install -m 0755 "/tmp/crowdsec-firewall-bouncer-${BOUNCER_VERSION}/crowdsec-firewall-bouncer" /usr/local/bin/crowdsec-firewall-bouncer; \
    rm -rf /tmp/*

COPY entrypoint.sh /entrypoint.sh
ENTRYPOINT ["/entrypoint.sh"]
