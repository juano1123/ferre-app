# Build stage
FROM node:22-alpine AS build
WORKDIR /user/app
COPY /user/*.json ./
COPY /user/*.lock ./
COPY /user/.env ./.env
COPY /user/. ./
RUN yarn install --ignore-scripts
RUN yarn run build

 # Run stage
FROM node:22-alpine AS run
WORKDIR /user/app
COPY /user/.env ./.env
COPY --from=build /user/app/dist ./dist
COPY --from=build /user/app/node_modules ./node_modules
COPY /user/*.json ./
EXPOSE 80 443 3000
CMD ["yarn", "start:prod"]

