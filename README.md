# CKA labs

My hands-on preparation for the **Certified Kubernetes Administrator** exam (target: April 2027).
Each lab is a task I solve on a local multi-node cluster, with the manifests and the commands I used to check the result.

> Not certified yet: this repository is the preparation, not the result.

## Run a practice cluster

```bash
./setup/start-cluster.sh      # 2-node minikube cluster, profile "cka"
./setup/stop-cluster.sh       # delete it when done
```

Every push is checked in CI: YAML lint and schema validation of all manifests ([validate workflow](.github/workflows/validate.yml)).

## Exam domains and progress

| Domain | Exam weight | Folder | Labs done |
|---|---|---|---|
| Troubleshooting | 30% | [05-troubleshooting](05-troubleshooting) | 0 |
| Cluster Architecture, Installation & Configuration | 25% | [04-cluster-architecture](04-cluster-architecture) | 0 |
| Services & Networking | 20% | [02-services-networking](02-services-networking) | 0 |
| Workloads & Scheduling | 15% | [01-workloads](01-workloads) | 1 |
| Storage | 10% | [03-storage](03-storage) | 0 |

## Lab list

- [x] 01 · [Deployment, probes, resources, rolling update and rollback](01-workloads/deployment-rollout)
- [ ] 01 · ConfigMaps and Secrets mounted as files and env
- [ ] 01 · Node affinity, taints and tolerations
- [ ] 02 · Services (ClusterIP, NodePort) and DNS debugging
- [ ] 02 · NetworkPolicy: default deny, then allow one app
- [ ] 02 · Ingress or Gateway API routing
- [ ] 03 · PersistentVolume, PersistentVolumeClaim and StorageClass
- [ ] 04 · RBAC: Role, RoleBinding and a ServiceAccount with least privilege
- [ ] 04 · etcd snapshot and restore
- [ ] 04 · Cluster upgrade with kubeadm (one minor version)
- [ ] 05 · Broken pod: CrashLoopBackOff, ImagePullBackOff, Pending
- [ ] 05 · Broken node: kubelet down, NotReady
- [ ] 05 · Broken Service: wrong selector, no endpoints

## Lab format

Each lab folder holds a `README.md` with **Task**, **Solution** (the commands, in exam style with `kubectl` imperative commands where they are faster) and **Check**, plus the manifests.
