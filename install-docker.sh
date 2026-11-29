#!/bin/bash

echo 

cat >> ~/.bashrc << 'EOF'

#Floci local GCP emulator

export CLOUDSDK_API_ENDPOINT_OVERRIDES_STORAGE=http://localhost:4588/
export CLOUDSDK_CORE_PROJECT=floci-local
export CLOUDSDK_AUTH_ACCESS_TOKEN=floci
EOF

source ~/.bashrc

sudo usermod -aG docker $USER && newgrp docker
sudo apt-get-install -y docker.io
sudo apt install docker-compose -y

