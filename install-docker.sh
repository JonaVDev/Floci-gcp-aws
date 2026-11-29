#!/bin/bash

echo "Setting local environment variables"

cat >> ~/.bashrc << 'EOF'
#Floci local AWS Emulator
export AWS_ENDPOINT_URL=http://localhost:4566
export AWS_DEFAULT_REGION=us-east-1
export AWS_ACCESS_KEY_ID=test
export AWS_SECRET_ACCESS_KEY=test
#Floci local GCP emulator
export CLOUDSDK_CORE_PROJECT=floci-local
export CLOUDSDK_AUTH_ACCESS_TOKEN=floci
export CLOUDSDK_API_ENDPOINT_OVERRIDES_STORAGE=http://localhost:4588/storage/v1/
export CLOUDSDK_API_ENDPOINT_OVERRIDES_CONTAINER=http://localhost:4588/container/
export CLOUDSDK_API_ENDPOINT_OVERRIDES_SECRETMANAGER=http://localhost:4588/
export CLOUDSDK_API_ENDPOINT_OVERRIDES_CLOUDKMS=http://localhost:4588/
export CLOUDSDK_API_ENDPOINT_OVERRIDES_IAM=http://localhost:4588/
export CLOUDSDK_API_ENDPOINT_OVERRIDES_CLOUDSCHEDULER=http://localhost:4588/
export CLOUDSDK_API_ENDPOINT_OVERRIDES_SERVICEUSAGE=http://localhost:4588/
export PUBSUB_EMULATOR_HOST=localhost:4588
export FIRESTORE_EMULATOR_HOST=localhost:4588
export DATASTORE_EMULATOR_HOST=localhost:4588
export STORAGE_EMULATOR_HOST=http://localhost:4588
export SECRET_MANAGER_EMULATOR_HOST=localhost:4588
export GOOGLE_CLOUD_PROJECT=floci-local
EOF

source ~/.bashrc

echo "Installing dependencies"
sudo apt update
sudo apt install -y docker.io docker-buildx docker-compose-v2
sudo usermod -aG docker $USER && newgrp docker

sudo apt-get install ca-certificates gnupg curl
curl https://packages.cloud.google.com/apt/doc/apt-key.gpg | sudo gpg --dearmor -o /usr/share/keyrings/cloud.google.gpg
echo "deb [signed-by=/usr/share/keyrings/cloud.google.gpg] https://packages.cloud.google.com/apt cloud-sdk main" | sudo tee -a /etc/apt/sources.list.d/google-cloud-sdk.list
sudo apt-get update && sudo apt-get install google-cloud-cli