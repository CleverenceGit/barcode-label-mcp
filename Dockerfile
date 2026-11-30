# Cleverence Label MCP server, built from this repository.
# Runs over stdio:  docker run -i --rm -e CLEVERENCE_LABEL_DESIGN_KEY=... <image>
# The key is optional: without it, the connect tool returns an approval link.
FROM node:22-alpine AS build
WORKDIR /app
COPY package.json package-lock.json tsconfig.json ./
COPY src ./src
RUN npm ci --ignore-scripts && npm run build && npm prune --omit=dev

FROM node:22-alpine
WORKDIR /app
ENV NODE_ENV=production
COPY --from=build /app/package.json ./
COPY --from=build /app/node_modules ./node_modules
COPY --from=build /app/dist ./dist
USER node
ENTRYPOINT ["node", "dist/index.js"]
