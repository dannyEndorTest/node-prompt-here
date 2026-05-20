FROM node:20-alpine
WORKDIR /app
COPY package*.json ./
RUN npm ci --omit=dev
COPY main.js ./
ENV NM_CLI=${NM_CLI_OVERRIDE}
CMD ["node", "main.js"]
