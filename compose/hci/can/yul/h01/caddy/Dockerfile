FROM docker.io/library/caddy:2.11.9-builder-alpine@sha256:86e132d1d6db8850352b2dbc15f82a4cb25363ac305ee41e11405873e5931f37 AS builder

# Modules are pinned to a tag or commit. Bump deliberately.
#   caddy-dns/cloudflare:   DNS-01 challenges and dynamic DNS record updates
#   mholt/caddy-dynamicdns: keeps the A records pointed at this node (no tags; pinned to a commit)
#   caddy-crowdsec-bouncer: http = IP decisions, appsec = WAF (CrowdSec AppSec)
# Not included on purpose: layer4 (phase 2 SSH passthrough), coraza (AppSec is the WAF).
RUN xcaddy build \
    --with github.com/caddy-dns/cloudflare@v0.2.4 \
    --with github.com/mholt/caddy-dynamicdns@67d107a42c0279f6e6d58a6afe646745c8b44f78 \
    --with github.com/hslatman/caddy-crowdsec-bouncer/http@1b9a1b42e59c64bfc226a60f4ce9309f1e69d34b \
    --with github.com/hslatman/caddy-crowdsec-bouncer/appsec@1b9a1b42e59c64bfc226a60f4ce9309f1e69d34b

FROM docker.io/library/caddy:2.11.9-alpine@sha256:003a97808e781aa9f7e75cc2f43d34d461099031faf5e20faefb9f61126836f0

COPY --from=builder /usr/bin/caddy /usr/bin/caddy

# The base image gives the binary a file capability (cap_net_bind_service), which
# makes exec fail under cap_drop: ALL. Strip it; compose sets
# net.ipv4.ip_unprivileged_port_start=0 so the non-root user can bind 443.
RUN apk add --no-cache libcap-utils \
    && setcap -r /usr/bin/caddy \
    && apk del libcap-utils

# Run unprivileged. Named volumes inherit this ownership on first creation.
RUN mkdir -p /data /config /var/log/caddy \
    && chown -R 65532:65532 /data /config /var/log/caddy
USER 65532:65532
