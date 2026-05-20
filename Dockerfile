# CVE-2020-7602: node-prompt-here invokes whatever binary $NM_CLI points to.
# When NM_CLI is set from an unsanitized env var (e.g. ENV NM_CLI=${USER_INPUT}),
# an attacker who can set env at deploy time gets arbitrary code execution.
# No upstream fix. Pin NM_CLI at build time to a vetted absolute path.

FROM node:20-alpine
WORKDIR /app
COPY package*.json ./
RUN npm ci --omit=dev
COPY main.js ./

# Pinned at build time — operator can override the underlying binary by
# rebuilding the image, not by twiddling deployment env.
ENV NM_CLI=/usr/local/bin/network-manager

USER node
CMD ["node", "main.js"]
