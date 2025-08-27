
# Étape 1 : build de l'application
FROM node:22-alpine as build-stage
WORKDIR /app
COPY . .
RUN npm install
RUN npm run build

# Étape 2 : conteneur léger pour exécuter l'app
FROM node:22-alpine

WORKDIR /app

COPY --from=build-stage /app/dist ./dist
COPY --from=build-stage /app/node_modules ./node_modules
COPY --from=build-stage /app/package.json ./

ENV NODE_ENV=production
ENV PORT=80
EXPOSE 80

CMD ["npm", "start"]