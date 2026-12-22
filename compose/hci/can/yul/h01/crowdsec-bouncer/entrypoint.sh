#!/bin/sh
# The bouncer does not expand environment variables in its config, so render
# the API key into a copy under /tmp (a tmpfs) and run from that.
set -eu
: "${API_KEY:?API_KEY is required (see example.env)}"
sed "s|__API_KEY__|${API_KEY}|" /etc/crowdsec-firewall-bouncer/config.yaml > /tmp/config.yaml
exec /usr/local/bin/crowdsec-firewall-bouncer -c /tmp/config.yaml
