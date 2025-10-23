FROM node:22-alpine AS base

WORKDIR /app

FROM base AS build

COPY ./app/package*.json ./

RUN npm ci

COPY ./app .

RUN npm run build

FROM base

COPY --from=build /app/package*.json ./
COPY --from=build /app/dist ./dist

RUN npm ci --only=production

CMD [ "npm", "start" ]
