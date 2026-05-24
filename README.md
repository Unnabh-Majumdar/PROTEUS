# PROTEUS
Underwater Simulator built with DAVE

An automated development environment for Autonomous Underwater Vehicle (AUV) simulation, built on ROS 2 Jazzy and Gazebo Harmonic. This platform leverages Docker containers to route 3D physics graphics directly to your host workspace via local X11 forwarding, optimized out-of-the-box for non-GPU system compatibility.

## System Requirements

### Hardware
* **CPU:** A modern multi-core CPU, e.g., Intel Core i5 (or equivalent)
* **Memory:** Minimum 8 GB of RAM
* **Graphics:** A discrete Graphics Card, e.g., Nvidia GTX 650
> **Performance Note:** The environment can be run without a GPU, but the Gazebo simulation will run much faster (achieving true real-time performance factor) with access to a dedicated GPU. Without a GPU, the physics simulation is likely to process slower than real-time.

### Software
* **Recommended Native OS:** Ubuntu Desktop 24.04 LTS Noble Numbat (64-bit)
* **Cross-Platform Compatibility:** If your host system is running an older distribution (e.g., Ubuntu 22.04 LTS Jammy Jellyfish), the system uses Docker container virtualization to run the core Ubuntu 24.04 environment seamlessly inside the container runtime layer without needing a clean host wipe.

---

## Directory Architecture Layout
The automated installer structures your environment entirely within a clean, centralized workspace master directory:
```text
~/proteus/
└── dave_ws/
    ├── dave_venv/      # Isolated Python environment for system dependency separation
    └── src/            # Target path for core AUV simulation source repositories
