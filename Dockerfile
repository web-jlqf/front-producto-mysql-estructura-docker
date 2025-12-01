# front-docker/Dockerfile
FROM nginx:alpine

# Opcional: borrar la config default
RUN rm /etc/nginx/conf.d/default.conf || true

# Config básica muy sencilla
RUN printf 'server {\n  listen 80;\n  root /usr/share/nginx/html;\n  index index.html;\n}\n' > /etc/nginx/conf.d/default.conf

# Copiamos tu front tal cual
COPY index.html /usr/share/nginx/html/
COPY styles.css /usr/share/nginx/html/
COPY app.js /usr/share/nginx/html/

