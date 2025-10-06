# Image Node officielle
FROM node:18-alpine

# Variable d'environnement pour le dépôt Git
ARG GIT_REPO=https://github.com/scorpiFr/docker-simple-node.git

# Répertoire de travail
WORKDIR /usr/src/app

# Installation de git
RUN apk add --no-cache git

# Cloner le dépôt
RUN git clone $GIT_REPO app

# Définir le dossier de travail sur le projet cloné
WORKDIR /usr/src/app/app

# Installer les dépendances Node
RUN npm install --production

# Exposer le port (à adapter selon ton projet Node)
EXPOSE 4000

# Lancer l'application
CMD ["node", "server.js"]


