
# Build stage
FROM node:22-alpine AS builder

WORKDIR /app

# Install dependencies
COPY package*.json ./
RUN npm ci

# Copy application
COPY . .

# Build production assets
RUN npm run build

# Production stage
FROM nginx:alpine

# Copy compiled application
COPY --from=builder /app/dist /usr/share/nginx/html

# Install wget for healthcheck
RUN apk add --no-cache wget

# Expose HTTP port
EXPOSE 80

# Container healthcheck
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
    CMD wget -q -O /dev/null http://127.0.0.1/ || exit 1
