#!/usr/bin/env bash
# Deletes the practice cluster and its Docker containers.
set -euo pipefail
minikube delete -p cka
