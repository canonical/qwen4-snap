# Qwen 4 inference snap
[![qwen4](https://snapcraft.io/qwen4/badge.svg)](https://snapcraft.io/qwen4)

Qwen 4 is an efficient multimodal instruction-tuned model with vision capabilities.

Use this snap to quickly install an optimized environment for local inference with Qwen 4.

The snap includes the following hardware-optimized inference engines:

* cpu: CPU-optimized for workstations
* nvidia-gpu: CUDA-optimized for workstation GPUs
* vulkan: Vulkan-optimized for AMD and Intel GPUs

The most suitable engine is automatically selected based on the available hardware.

#### Install
```shell
sudo snap install qwen4
```

#### Run
```shell
qwen4
```

> [!TIP]
> Some accelerators require extra [drivers](https://documentation.ubuntu.com/inference-snaps/how-to/setup/drivers/) to be usable with this snap.

## Resources

📚 **[Documentation](https://documentation.ubuntu.com/inference-snaps/)**, learn how to use inference snaps

💬 **[Discussions](https://github.com/canonical/inference-snaps/discussions)**, ask questions and share ideas

🐛 **[Issues](https://github.com/canonical/inference-snaps/issues)**, report bugs and request features

## Build and install from source

Clone the repo:
```shell
git clone https://github.com/canonical/qwen4-snap
cd qwen4-snap
```

Initialize the development environment:
```shell
make init
```

Build and install snap:
```shell
make build
make install
```
