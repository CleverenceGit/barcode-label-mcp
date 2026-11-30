# Cleverence Label MCP server, built from this repository.
# Runs over stdio:  docker run -i --rm -v cleverence-label:/home/node/.cleverence <image>
# The connect tool saves its key in the volume. Or pass -e CLEVERENCE_LABEL_DESIGN_KEY=... instead.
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
# connect saves the key here. Mount a volume on this folder to keep it between runs.
RUN mkdir -p /home/node/.cleverence && chown node:node /home/node/.cleverence
USER node
ENTRYPOINT ["node", "dist/index.js"]
