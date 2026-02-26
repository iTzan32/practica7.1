# Cambia el 14 por el 22 para que coincida con tu sistema
FROM node:22-slim 

# El resto de tu archivo está perfecto, solo cambia la ruta si quieres 
# algo más estándar, pero /usr/src/app funciona bien.
WORKDIR /app

COPY package.json yarn.lock ./
RUN yarn install

COPY . .

EXPOSE 8080

CMD [ "node", "app.js" ]