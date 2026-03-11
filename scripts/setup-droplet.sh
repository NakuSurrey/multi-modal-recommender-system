#!/bin/bash
# ============================================
# Multi-Modal Recommender System
# DigitalOcean Droplet Setup Script
# ============================================
# Run this on a fresh Ubuntu 22.04 Droplet:
#   ssh root@YOUR_DROPLET_IP
#   bash setup-droplet.sh
# ============================================

set -e

echo "=========================================="
echo "  Setting up Multi-Modal Recommender"
echo "=========================================="

# ── 1. System Updates ──
echo "[1/7] Updating system packages..."
apt-get update && apt-get upgrade -y

# ── 2. Install Docker ──
echo "[2/7] Installing Docker..."
if ! command -v docker &> /dev/null; then
    curl -fsSL https://get.docker.com | sh
    systemctl enable docker
    systemctl start docker
    echo "Docker installed: $(docker --version)"
else
    echo "Docker already installed: $(docker --version)"
fi

# ── 3. Install Docker Compose ──
echo "[3/7] Verifying Docker Compose..."
docker compose version || {
    echo "Docker Compose not found. Installing..."
    apt-get install -y docker-compose-plugin
}
echo "Docker Compose: $(docker compose version)"

# ── 4. Install useful tools ──
echo "[4/7] Installing utilities..."
apt-get install -y git make curl htop

# ── 5. Clone the repo ──
echo "[5/7] Cloning repository..."
PROJECT_DIR="/opt/multi-modal-recommender-system"
if [ -d "$PROJECT_DIR" ]; then
    echo "Project directory already exists. Pulling latest..."
    cd "$PROJECT_DIR" && git pull origin main
else
    git clone https://github.com/YOUR_USERNAME/multi-modal-recommender-system.git "$PROJECT_DIR"
    cd "$PROJECT_DIR"
fi

# ── 6. Set up environment ──
echo "[6/7] Setting up environment..."
if [ ! -f .env ]; then
    cp .env.example .env
    echo "⚠️  IMPORTANT: Edit /opt/multi-modal-recommender-system/.env with your actual values!"
    echo "   Run: nano /opt/multi-modal-recommender-system/.env"
else
    echo ".env already exists — skipping"
fi

# ── 7. Configure firewall ──
echo "[7/7] Configuring firewall..."
ufw allow OpenSSH
ufw allow 80/tcp    # Nginx
ufw allow 443/tcp   # HTTPS (future)
ufw --force enable

echo ""
echo "=========================================="
echo "  ✅ Setup Complete!"
echo "=========================================="
echo ""
echo "Next steps:"
echo "  1. Edit your .env file:"
echo "     nano $PROJECT_DIR/.env"
echo ""
echo "  2. Start all services:"
echo "     cd $PROJECT_DIR"
echo "     make up"
echo ""
echo "  3. Check health:"
echo "     make health"
echo ""
echo "  4. View logs:"
echo "     make logs"
echo ""
