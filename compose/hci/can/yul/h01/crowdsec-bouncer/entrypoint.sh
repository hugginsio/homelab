#!/bin/sh
# sed wizardry used to render API key into config file.
set -eu
: "${API_KEY:?API_KEY is required (see example.env)}"
sed "s|__API_KEY__|${API_KEY}|" /etc/crowdsec-firewall-bouncer/config.yaml > /tmp/config.yaml
exec /usr/local/bin/crowdsec-firewall-bouncer -c /tmp/config.yaml
