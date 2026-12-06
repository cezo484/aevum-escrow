# Freelance Escrow demo page — packaged demo image.
# No dependencies: the server is plain Node, the page is static.
# NOTE: not build-tested in the dev VM (no Docker there);
# build on any machine with Docker before relying on it.
#   docker build -t aevum-escrow .
#   docker run -p 3000:3000 aevum-escrow
# Then open http://localhost:3000
FROM node:20-alpine
WORKDIR /app
COPY package.json ./
COPY src/ ./src/
COPY public/ ./public/
USER node
EXPOSE 3000
# 0.0.0.0 inside the container only; publish the port explicitly
# with -p when running. Outside Docker the server binds loopback.
CMD ["node", "src/cli.js", "serve", "--host", "0.0.0.0"]
