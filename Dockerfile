# Minimal static landing for phidang.dev — served by nginx.
# Coolify: build pack = Dockerfile (most reliable for a single static page).
FROM nginx:alpine
COPY public/ /usr/share/nginx/html/
EXPOSE 80
