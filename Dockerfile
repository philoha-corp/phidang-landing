# Minimal static landing for phidang.dev — served by nginx.
# Coolify: build pack = Dockerfile (most reliable for a single static page).
FROM nginx:alpine
COPY public/ /usr/share/nginx/html/
EXPOSE 80
HEALTHCHECK --interval=30s --timeout=5s CMD wget -qO- http://localhost/ >/dev/null 2>&1 || exit 1
