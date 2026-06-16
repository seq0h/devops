#!/bin/bash

cd /opt/webapp || exit

git pull origin main

docker build -t minu-veeb .

docker stop webapp 2>/dev/null
docker rm webapp 2>/dev/null

docker run -d -p 8080:80 --name webapp minu-veeb
