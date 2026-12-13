# redis:7-alpine
FROM redis@sha256:7f7d30b7fdd09467bac58198a1f166dd69789d348d4fe859cccb20e0cf287fbe
RUN apk upgrade --no-cache libcrypto3 libssl3

# Sem root: o usuário redis da imagem oficial é dono de /data; nenhuma porta privilegiada é usada.
USER redis
