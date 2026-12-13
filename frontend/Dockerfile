# node:24-alpine
FROM node@sha256:8a32c8cf649a49915a66e81e7a609223c708d0adabf288ee3f4077d765542f85 AS build
RUN apk upgrade --no-cache
COPY patch-npm-undici.cjs /tmp/patch-npm-undici.cjs
RUN npm install --global npm@12.2.1 --ignore-scripts \
    && node /tmp/patch-npm-undici.cjs
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci --ignore-scripts
COPY . .
# O npm global só é necessário até o build; removido em seguida porque embute tar 7.5.x
# (vulnerável) e nenhuma versão do npm 12 traz tar 8. A imagem final copia apenas o dist.
RUN npm run build \
    && rm -rf /usr/local/lib/node_modules/npm /usr/local/bin/npm /usr/local/bin/npx

# Variante sem root do nginx oficial: processo mestre e workers como usuario nginx (porta 8080).
# nginxinc/nginx-unprivileged:1.31-alpine (mainline: a linha 1.30 ainda não publicou as correções do nginx 1.30.7)
FROM nginxinc/nginx-unprivileged@sha256:b5047b9b76845eac124358373c6852377c52e4b05834a47647e955dd91cb8f1e
USER root
RUN apk upgrade --no-cache \
    && apk add --no-cache 'curl>=8.23.0-r0' 'libcurl>=8.23.0-r0'
USER nginx
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /app/dist /usr/share/nginx/html
EXPOSE 8080
