# Octbrow - Playwright/Chromium browser automation web app
FROM mcr.microsoft.com/playwright:v1.60.0-jammy

WORKDIR /app

# Install dependencies first for better layer caching
COPY package.json package-lock.json ./
RUN npm install

# Copy the rest of the source and build
COPY . .
ENV NODE_ENV=production
RUN npm run build

# Render injects PORT at runtime; the server reads process.env.PORT
EXPOSE 3000
CMD ["npm", "start"]
