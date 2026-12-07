# Lab 01 · Deployment, probes, resources, rolling update and rollback

Domain: Workloads & Scheduling · Tested on a 2-node minikube cluster, Kubernetes v1.35.

## Task

1. In a namespace `lab01`, run 3 replicas of an nginx web server (`web`) that:
   - runs as a non-root user with no privilege escalation, all capabilities dropped and a read-only root filesystem;
   - has CPU and memory requests and limits;
   - has a readiness probe and a liveness probe;
   - never drops below 3 ready pods during an update.
2. Upgrade the image to nginx 1.28 and record why.
3. Roll back to the previous version and confirm the image.

## Solution

```bash
kubectl apply -f deployment.yaml
kubectl -n lab01 rollout status deploy/web

# 2. upgrade, with a change cause for the history
kubectl -n lab01 set image deploy/web nginx=nginxinc/nginx-unprivileged:1.28-alpine
kubectl -n lab01 annotate deploy/web kubernetes.io/change-cause="upgrade nginx to 1.28" --overwrite
kubectl -n lab01 rollout status deploy/web
kubectl -n lab01 rollout history deploy/web

# 3. roll back to the previous revision
kubectl -n lab01 rollout undo deploy/web
kubectl -n lab01 rollout status deploy/web
```

Key points in [deployment.yaml](deployment.yaml):
- `maxUnavailable: 0` and `maxSurge: 1`: a new pod must be ready before an old one goes, so capacity never drops.
- `readOnlyRootFilesystem: true` works because nginx only writes to `/tmp`, mounted as an `emptyDir`.
- `automountServiceAccountToken: false`: the pod does not need the API, so it gets no token.

## Check

```bash
kubectl -n lab01 get pods -o wide        # 3/3 Running, spread over both nodes
kubectl -n lab01 get deploy web -o jsonpath='{.spec.template.spec.containers[0].image}'
# -> nginxinc/nginx-unprivileged:1.27-alpine after the rollback
kubectl -n lab01 exec deploy/web -- id   # -> uid=101(nginx), not root
```

## What I learned

- `kubectl rollout undo` warns when the Deployment was created with `kubectl apply`: the last-applied annotation still holds the old spec, so the next `apply` would undo the rollback. In real life, roll back by applying the previous manifest from Git.
- `--record` is deprecated: the change cause is set with the `kubernetes.io/change-cause` annotation.

## Clean up

```bash
kubectl delete namespace lab01
```
