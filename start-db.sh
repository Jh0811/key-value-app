MONGODB_IMAGE="mongodb/mongodb-community-server"
MONGODB_TAG=8.0-ubi8-slim
source .env.db

#Root Credentials
ROOT_USERNAME="root"
ROOT_PASSWORD="rootpassword"

#Key Value Credentials
KEY_DB_NAME="key-value-db"
KEY_USERNAME="key-value-user"
KEY_PASSWORD="key-value-password"

# Connectivity
source .env.network
LOCALHOST_PORT=27017
CONTAINER_PORT=27017


#Storage

source .env.volume
VOLUME_CONTAINER_PATH="/data/db"

souurce setup.sh

if [ "$(docker ps -q -f name=$CONTAINER_NAME)" ]; then
    echo "Container $CONTAINER_NAME is already running."
else
    echo "Starting MongoDB container..."
fi



docker run  --rm  -d --name $CONTAINER_NAME \
 -e MONGO_INITDB_ROOT_USERNAME=$ROOT_USERNAME \
    -e MONGO_INITDB_ROOT_PASSWORD=$ROOT_PASSWORD \
    -e KEY_DB_NAME=$KEY_DB_NAME \
    -e KEY_USERNAME=$KEY_USERNAME \
    -e KEY_PASSWORD=$KEY_PASSWORD \
    -v ./db-config/mongo-init.js:/docker-entrypoint-initdb.d/mongo-init.js:ro \
    -p $LOCALHOST_PORT:$CONTAINER_PORT \
    -v $VOLUME_NAME:$VOLUME_CONTAINER_PATH \
    --network $NETWORK_NAME \
$MONGODB_IMAGE:$MONGODB_TAG 

  