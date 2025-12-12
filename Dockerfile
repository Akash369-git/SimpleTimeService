# Simple single-stage Dockerfile (non-root)
FROM node:18-alpine

WORKDIR /app

# Create non-root user
RUN addgroup -S appgroup && adduser -S appuser -G appgroup

# Copy dependency files first (for caching)
COPY package.json package-lock.json* ./

# Install production dependencies only
RUN if [ -f package-lock.json ]; then npm ci --only=production; else npm install --only=production; fi

# Copy app source (make sure server.js is in the build context)
COPY . .

# Make appuser own the files and switch to non-root
RUN chown -R appuser:appgroup /app
USER appuser

ENV PORT=3000
EXPOSE 3000

CMD ["node", "server.js"]
