#!/bin/bash

echo "🚀 Starting Docker installation..."
sudo apt update
sudo apt install -y apt-transport-https ca-certificates curl software-properties-common

curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo apt-key add -
sudo add-apt-repository -y "deb [arch=amd64] https://download.docker.com/linux/ubuntu focal stable"

sudo apt update
sudo apt install -y docker-ce docker-compose-plugin
echo "✅ Docker installation completed!"

echo "📂 Creating n8n data volume..."
mkdir -p /root/n8n_data
sudo chown -R 1000:1000 /root/n8n_data
sudo chmod -R 755 /root/n8n_data
echo "✅ n8n data volume is ready!"

# 🌍 External IP
export EXTERNAL_IP=http://"$(hostname -I | awk '{print $1}')"

# 🔐 Required by task runners
export N8N_RUNNERS_AUTH_TOKEN=$(openssl rand -hex 32)

echo "🔑 Runner auth token generated"
echo "🌐 External IP: $EXTERNAL_IP"

echo "🐳 Starting n8n with task runners..."
wget https://raw.githubusercontent.com/infosec-git/n8n_vps_install/refs/heads/main/compose.yaml -O compose.yaml
export EXTERNAL_IP=http://"$(hostname -I | cut -f1 -d' ')"
sudo -E docker compose up -d

echo "🎉 Installation complete!"
echo "👉 Open n8n at: $EXTERNAL_IP"
