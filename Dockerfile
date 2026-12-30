FROM node:24.24.0-alpine AS build

ADD . /code
WORKDIR /code
RUN npm ci
RUN npm run build
RUN npm prune --omit=dev

FROM node:24.24.0-alpine AS runtime

RUN apk upgrade --no-cache

RUN rm -rf /usr/local/lib/node_modules \
    /usr/local/bin/npm /usr/local/bin/npx /usr/local/bin/corepack \
    /usr/local/bin/yarn /usr/local/bin/yarnpkg /opt/yarn-*

COPY --from=build /code /code
WORKDIR /code

EXPOSE 5000
CMD ["node", "./dist/src/app.js"]
