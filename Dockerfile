FROM node:22-alpine@sha256:fe4f6d74e20370acb04ad889077d14d0f64a9c8ea6a42bc60cddf1e844699914

# Install curl for health checks
RUN apk add --no-cache curl git

WORKDIR /app

# Dependencies install from the committed lockfile (npm ci), so source + lockfile + image describe the
# same dependency set (same fix as issue-service/events-service in Z9.1).
COPY package.json package-lock.json ./
RUN npm ci --omit=dev

COPY . .

EXPOSE 4003

CMD ["npm", "start"]