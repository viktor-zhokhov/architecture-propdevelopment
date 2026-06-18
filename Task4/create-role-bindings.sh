#!/bin/bash
# Скрипт привязки пользователей к ролям
set -euo pipefail

# devops-admin → cluster-admin-role (полный доступ)
kubectl apply -f - <<'EOF'
apiVersion: rbac.authorization.k8s.io/v1
kind: ClusterRoleBinding
metadata:
  name: devops-admin-binding
subjects:
  - kind: User
    name: devops-admin
    apiGroup: rbac.authorization.k8s.io
roleRef:
  kind: ClusterRole
  name: cluster-admin-role
  apiGroup: rbac.authorization.k8s.io
EOF

# ops-engineer → cluster-operator (управление нагрузками)
kubectl apply -f - <<'EOF'
apiVersion: rbac.authorization.k8s.io/v1
kind: ClusterRoleBinding
metadata:
  name: ops-engineer-binding
subjects:
  - kind: User
    name: ops-engineer
    apiGroup: rbac.authorization.k8s.io
roleRef:
  kind: ClusterRole
  name: cluster-operator
  apiGroup: rbac.authorization.k8s.io
EOF

# analyst → cluster-viewer (только просмотр)
kubectl apply -f - <<'EOF'
apiVersion: rbac.authorization.k8s.io/v1
kind: ClusterRoleBinding
metadata:
  name: analyst-binding
subjects:
  - kind: User
    name: analyst
    apiGroup: rbac.authorization.k8s.io
roleRef:
  kind: ClusterRole
  name: cluster-viewer
  apiGroup: rbac.authorization.k8s.io
EOF

echo "=== Привязки созданы ==="
kubectl get clusterrolebindings devops-admin-binding ops-engineer-binding analyst-binding
