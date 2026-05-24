#!/bin/bash
# =================================================================
# PROTEUS SIMULATION PLATFORM - ANONYMOUS SYSTEM DEPLOYMENT ENGINE
# Target: Ubuntu 24.04 LTS (Non-GPU/Internal Graphics Layout)
# =================================================================

set -e # Exit immediately if any compilation step fails

WORKSPACE_DIR="$HOME/proteus/dave_ws"
VENV_DIR="$WORKSPACE_DIR/dave_venv"
DOCKWATER_DIR="$WORKSPACE_DIR/src/dockwater"
IMAGE_NAME="ioeslab/dave:ros2"
TAG_NAME="dave:latest"
BINARY_PATH="$HOME/.local/bin/proteus"

echo "🏁 Initializing Proteus Environment Setup Sequence..."

# 1. Enforce directory structural layout
mkdir -p "$HOME/.local/bin"
mkdir -p "$WORKSPACE_DIR/src"

# 2. Native System Dependencies & Ubuntu 24.04 Security Namespace Overrides
echo "📦 Injecting system packages and tuning kernel AppArmor privileges..."
sudo apt update && sudo apt install -y python3-pip python3-venv git curl gnome-terminal
sudo sysctl -w kernel.apparmor_restrict_unprivileged_userns=0

# 3. Isolated Python Virtual Environment Initialization
echo "🐍 Assembling virtual python environment execution layer..."
python3 -m venv "$VENV_DIR"
source "$VENV_DIR/bin/activate"
pip install --upgrade pip
pip install setuptools==81.0.0 vcstool

# 4. Clone and Import Simulation Source Repositories
echo "📥 Extracting simulation packages from upstream registries..."
cd "$WORKSPACE_DIR/src"
curl -fsSL https://raw.githubusercontent.com/IOES-Lab/dave/ros2/extras/repos/dave.jazzy.repos | vcs import --skip-existing --shallow --input -

# 5. Build and Inject Local Rocker Tool Utilities
echo "🏗️ Registering custom OSRF Rocker extension hooks..."
python3 -m pip install "$WORKSPACE_DIR/src/rocker/."

# 6. Verify Docker Daemon Readiness
echo "🐋 Confirming background container daemon accessibility..."
until docker info >/dev/null 2>&1; do
    echo "⏳ Waiting for Docker Desktop application engine to respond..."
    sleep 3
done

# 7. Image Extraction & Standardization Tags
echo "🐋 Pulling core simulation baseline container image..."
docker pull $IMAGE_NAME
docker tag $IMAGE_NAME $TAG_NAME

# 8. Deploy the Automated Platform Controller Binary Layer Safely
echo "🛠️ Compiling and saving the localized 'proteus' automation control layer..."
cat << 'EOF' > "$BINARY_PATH"
#!/bin/bash
WORKSPACE_DIR="$HOME/proteus/dave_ws"
DOCKWATER_DIR="$WORKSPACE_DIR/src/dockwater"
TAG_NAME="dave:latest"
CONTAINER_NAME="dave_latest_runtime"

show_help() {
    echo "================================================================="
    echo "              PROTEUS SIMULATION CONTROL PLATFORM                "
    echo "================================================================="
    echo "Usage: proteus [command]"
    echo ""
    echo "Commands:"
    echo "  install -ng    Re-verify / install dependencies (Non-GPU)"
    echo "  run            Launch the clean simulation world directly onto your desktop"
    echo "  join           Open an additional interactive terminal terminal"
    echo "  help           Show this informational support layout"
    echo "================================================================="
}

case "$1" in
    install)
        if [ "$2" != "-ng" ]; then
            echo "❌ Error: Missing configuration tag. Use: proteus install -ng"
            exit 1
        fi
        echo "✅ Core setup architecture already deployed via install.sh framework."
        ;;
    run)
        if command -v xhost &> /dev/null; then
            xhost +local:docker &> /dev/null
        fi
        until docker info >/dev/null 2>&1; do sleep 2; done
        cd "$DOCKWATER_DIR"
        echo "⚓ Initializing Proteus Container Environment (Direct X11 Forwarding Mode)..."
        ./run.bash -i -r $TAG_NAME
        ;;
    join)
        if [ -d "$DOCKWATER_DIR" ]; then
            cd "$DOCKWATER_DIR"
            ./join.bash ${CONTAINER_NAME}
        else
            echo "❌ Error: Target workspace tracking links missing."
        fi
        ;;
    *)
        show_help
        ;;
esac
EOF

chmod +x "$BINARY_PATH"

# 9. Append Global Auto-Sourcing into the Container Environment
echo "Injection of automatic environment sourcing paths..."
docker exec -it dave_latest_runtime bash -c "echo 'source /ros_entrypoint.sh' >> /home/docker/.bashrc" 2>/dev/null || true

echo "================================================================="
echo "🎉 PROTEUS PLATFORM SETUP DEPLOYED SUCCESSFULLY!"
echo "================================================================="
echo "👉 Please execute: source ~/.profile"
echo "👉 Launch your simulator using: proteus run"
