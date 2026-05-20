FROM node:20-alpine
WORKDIR /app
COPY package*.json ./
RUN npm ci --omit=dev
COPY main.js ./
ENV NM_CLI=/usr/local/bin/network-manager
CMD ["node", "main.js"]
