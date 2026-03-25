sudo docker service create --replicas 3 --name python_frontend --network frontend_net -p 80:80 bretfisher/examplevotingapp_vote



sudo docker service create --replicas 1 --name redis --network frontend_net  redis:3.2

sudo docker service create --replicas 1 --name worker --network frontend_net --network backend_net  bretfisher/examplevotingapp_worker


sudo docker service create --replicas 1 --name db --network backend_net --mount type=volume,source=db-data,target=/var/lib/postgresql/data -e POSTGRES_HOST_AUTH_METHOD=trust postgres:9.4


sudo docker service create --replicas 1 --name result --network backend_net -p 5001:80 bretfisher/examplevotingapp_result