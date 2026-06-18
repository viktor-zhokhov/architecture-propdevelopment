#!/bin/bash
# Скрипт создания ролей Kubernetes
set -euo pipefail

# Роль 1: cluster-admin-role — полный доступ (включая секреты и RBAC)
kubectl apply -f - <<'EOF'
apiVersion: rbac.authorization.k8s.io/v1
kind: ClusterRole
metadata:
  name: cluster-admin-role
rules:
  - apiGroups: ["*"]
    resources: ["*"]
    verbs: ["*"]
EOF

# Роль 2: cluster-operator — управление нагрузками, секреты только на чтение
kubectl apply -f - <<'EOF'
apiVersion: rbac.authorization.k8s.io/v1
kind: ClusterRole
metadata:
  name: cluster-operator
rules:
  - apiGroups: ["", "apps"]
    resources:
      - pods
      - deployments
      - replicasets
      - statefulsets
      - daemonsets
      - services
      - configmaps
      - persistentvolumeclaims
    verbs: ["get", "list", "watch", "create", "update", "patch", "delete"]
  - apiGroups: ["networking.k8s.io"]
    resources:
      - ingresses
    verbs: ["get", "list", "watch", "create", "update", "patch", "delete"]
  - apiGroups: [""]
    resources:
      - secrets
    verbs: ["get", "list"]
  - apiGroups: [""]
    resources:
      - nodes
      - namespaces
      - events
    verbs: ["get", "list", "watch"]
  - apiGroups: [""]
    resources:
      - pods/log
    verbs: ["get", "list"]
EOF

# Роль 3: cluster-viewer — только просмотр, без секретов
kubectl apply -f - <<'EOF'
apiVersion: rbac.authorization.k8s.io/v1
kind: ClusterRole
metadata:
  name: cluster-viewer
rules:
  - apiGroups: ["", "apps"]
    resources:
      - pods
      - deployments
      - replicasets
      - statefulsets
      - daemonsets
      - services
      - configmaps
      - persistentvolumeclaims
      - namespaces
      - nodes
      - events
    verbs: ["get", "list", "watch"]
  - apiGroups: ["networking.k8s.io"]
    resources:
      - ingresses
    verbs: ["get", "list", "watch"]
  - apiGroups: [""]
    resources:
      - pods/log
    verbs: ["get", "list"]
EOF

echo "=== Роли созданы ==="
kubectl get clusterroles cluster-admin-role cluster-operator cluster-viewer
