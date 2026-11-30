# Build the static site with Next, then serve the files with nginx: a few MB of memory instead of a
# Next/Node server that stays running. Railway uses this file automatically (see railway.json).
FROM node:22-alpine AS build
WORKDIR /app
ENV NEXT_TELEMETRY_DISABLED=1
COPY package.json package-lock.json ./
RUN npm ci --no-audit --no-fund
COPY . .
RUN npm run build

FROM nginx:alpine
COPY deploy/nginx.conf /etc/nginx/nginx.conf
COPY deploy/site.conf.template /etc/nginx/site.conf.template
COPY deploy/start.sh /start.sh
COPY --from=build /app/out /srv
ENTRYPOINT []
CMD ["/start.sh"]
