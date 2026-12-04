SHELL := /bin/bash

# Always run `hf` via pipx to avoid relying on local `hf` installations.
hf := pipx run --spec "huggingface_hub[cli]" hf

SNAP_NAME ?= qwen4
ENGINE ?= cpu

.PHONY: all help init init-submodules install-deps download-models \
	model-35b-a3b-q4-k-xl \
	mmproj-35b-a3b-bf16-gguf \
	engram-35b-a3b-iq4-nl-gguf \
	build install upload smoke-test

all: help

#
# Main targets
#

help: ## Show this help message
	@echo "Usage: make <target>"
	@echo
	@echo "Targets:"
	@# List all targets with descriptions (lines starting with '##'):
	@grep -E '^[a-zA-Z0-9_-]+:.*## .*$$' $(MAKEFILE_LIST) | \
		sort | \
		awk 'BEGIN {FS = ":.*## "}; {printf "  %-11s %s\n", $$1, $$2}'

init: init-submodules install-deps download-models ## Initialize the build environment (dependencies, model weights, submodules, etc.)

build: ## Build the snap
	./dev/build.sh

install: ## Install the snap
	./dev/install.sh

upload: ## Upload the snap
	./dev/upload.sh

smoke-test: ## Run smoke tests (override with SNAP_NAME=... ENGINE=...)
	sudo ./dev/smoke-test.sh $(SNAP_NAME) $(ENGINE)

#
# Supporting targets
#

install-deps:
	@echo "Installing dependencies..."
	@# Ensure pipx is available for running the hf CLI.
	@command -v pipx >/dev/null 2>&1 || { \
		sudo apt-get update; \
		sudo apt-get install -y pipx; \
	}

init-submodules:
	@echo "Initializing submodules..."
	@if git submodule status | grep -q '^-'; then \
		git submodule update --init; \
	fi

download-models: model-35b-a3b-q4-k-xl mmproj-35b-a3b-bf16-gguf engram-35b-a3b-iq4-nl-gguf

model-35b-a3b-q4-k-xl:
	$(hf) download inference-snaps/Qwen4-35B-A3B-GGUF-5GB \
		--include "Qwen4-35B-A3B-UD-Q4_K_XL-0000*-of-00005.gguf" \
		--local-dir components/model-35b-a3b-q4-k-xl-gguf

mmproj-35b-a3b-bf16-gguf:
	$(hf) download unsloth/Qwen4-35B-A3B-GGUF mmproj-BF16.gguf \
		--local-dir components/mmproj-35b-a3b-bf16-gguf/

engram-35b-a3b-iq4-nl-gguf:
	$(hf) download inference-snaps/Qwen4-35B-A3B-GGUF-5GB \
		--include "Qwen4-35B-A3B-engram-IQ4_NL.gguf_file.*" \
		--local-dir components/engram-35b-a3b-iq4-nl-gguf
