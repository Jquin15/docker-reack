# 1. imagen base para levantar el proyecto
FROM node:22-alpine as build

# 2. Establecer el directorio de trabajo dentro del contenedor
WORKDIR /app

# 2.1. instalar pnpm
RUN corepack enable

# 3. Copiamos los archivos de dependencias e instalamos
COPY package*.json pnpm-lock.yaml ./

# 3.1. Intalar dependencias
RUN npm install --frozen-lockfile

# 4. Copiamos el resto del código del proyecto
COPY . .

#Ejecutar el proyecto
RUN pnpm build

#ETAPA 2 produccion
FROM nginx:alpine as production

#copiar hacia Nginx el resultado de build (carpeta dist)
COPY --from=build /app/dist /usr/share/nginx/html

#pierto a exponer
EXPOSE 80

#comando para inicar el contenedor
CMD ["nginx", "-g", "daemon off"]