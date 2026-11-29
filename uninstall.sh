sudo systemctl stop docker docker.socket containerd 2>/dev/null
for pkg in docker.io docker-doc docker-compose docker-compose-v2 docker-buildx podman-docker containerd runc docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin; do sudo apt purge -y $pkg 2>/dev/null; done
sudo apt autoremove --purge -y