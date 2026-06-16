#Responsible for creating volumes and networks for the MongoDB container

source .env.network
source .env.volume
source .env.db

if [ "$(docker ps -q -f name=$CONTAINER_NAME)" ]; then
     docker kill $CONTAINER_NAME
    echo "Container $CONTAINER_NAME is running. Please stop the container before cleaning up."
    exit 1
    else
      echo "Container $CONTAINER_NAME is not running."
fi

if [ "$(docker volume ls -q -f name=$VOLUME_NAME)" ]; then
     docker volume rm $VOLUME_NAME
else
   
    echo "Volume $VOLUME_NAME doesn't exist."
fi

if [ "$(docker network ls -q -f name=$NETWORK_NAME)" ]; then
    docker network rm $NETWORK_NAME
else
   
    echo "Network $NETWORK_NAME doesn't exist."
fi
