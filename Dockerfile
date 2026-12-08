# NexRide API. The server code is packed in nexride-backend.tar.gz (from the backend folder of the project).
FROM node:22-alpine
WORKDIR /app
COPY nexride-backend.tar.gz /tmp/app.tar.gz
RUN tar -xzf /tmp/app.tar.gz -C /app && rm /tmp/app.tar.gz && npm install --omit=dev && mkdir -p /app/uploads
ENV NODE_ENV=production
EXPOSE 4000
CMD ["sh", "-c", "node src/migrate.js && node src/index.js"]
