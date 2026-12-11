FROM node:24-bookworm-slim
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci --omit=dev
COPY --chown=node:node src ./src
ARG APP_COMMIT_SHA=unknown
ENV NODE_ENV=production PORT=3000 APP_COMMIT_SHA=${APP_COMMIT_SHA}
USER node
EXPOSE 3000
CMD ["node", "src/index.js"]
