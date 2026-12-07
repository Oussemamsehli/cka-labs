#!/usr/bin/env bash
# Starts a 2-node practice cluster (one control plane, one worker) under the profile "cka".
set -euo pipefail
minikube start -p cka --nodes 2 --cpus 2 --memory 2200 --driver docker
kubectl config use-context cka
kubectl get nodes -o wide
