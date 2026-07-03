#define a base da imagem
FROM node:22-alpine

#define a pasta de trabalho do container
WORKDIR /app

#copia os arquivos de dependencias
COPY package.json package-lock.json ./

#roda o comando para instalar as dependencias
RUN npm i

#copia o restante do codigo
COPY . .

CMD ["npm", "run", "test"]