#!/bin/bash

cd ~/app

echo "Pulling latest code..."
git pull origin main

echo "Building Docker image..."
docker build -t python-devops-app .

echo "Stopping old container..."
docker stop app || true
docker rm app || true

echo "Starting new container..."
docker run -d -p 3000:3000 --name app python-devops-app

echo "Deployment done!"
