FROM alpine:latest

RUN apk add --no-cache tailscale iptables ip6tables curl

ENV TS_AUTHKEY=""
ENV TS_HOSTNAME="zeabur-vpn"
ENV TS_STATE_DIR="/var/lib/tailscale"

RUN mkdir -p /var/lib/tailscale /var/run/tailscale

CMD sh -c "\
  tailscaled --tun=userspace-networking --state=${TS_STATE_DIR}/tailscaled.state --socket=/var/run/tailscale/tailscaled.sock & \
  sleep 3 && \
  tailscale --socket=/var/run/tailscale/tailscaled.sock up \
    --authkey=${TS_AUTHKEY} \
    --hostname=${TS_HOSTNAME} \
    --advertise-exit-node \
    --accept-routes && \
  echo 'Tailscale is up!' && \
  tail -f /dev/null"
