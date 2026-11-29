FROM node:20-alpine

ENV NODE_ENV=production
WORKDIR /app

COPY package*.json ./
RUN npm ci --omit=dev

COPY server.js index.html ./
RUN mkdir -p /app/pdfs && chown -R node:node /app
USER node

EXPOSE 5000
CMD ["npm", "start"]
