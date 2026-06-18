#!/bin/bash
# Скрипт создания пользователей Kubernetes через сертификаты
# Предварительно должен быть запущен Minikube: minikube start

set -euo pipefail

USERS=("devops-admin" "ops-engineer" "analyst")
CLUSTER_NAME="minikube"
CLUSTER_SERVER=$(kubectl config view -o jsonpath='{.clusters[?(@.name=="minikube")].cluster.server}')
CA_CERT=~/.minikube/ca.crt
CA_KEY=~/.minikube/ca.key

mkdir -p certs

for USER in "${USERS[@]}"; do
  echo "=== Создание пользователя: $USER ==="

  # 1. Генерация приватного ключа
  openssl genrsa -out "certs/${USER}.key" 2048

  # 2. Создание CSR (Common Name = имя пользователя)
  openssl req -new \
    -key "certs/${USER}.key" \
    -out "certs/${USER}.csr" \
    -subj "/CN=${USER}/O=propdevelopment"

  # 3. Подпись сертификата CA Minikube (срок 365 дней)
  openssl x509 -req \
    -in "certs/${USER}.csr" \
    -CA "$CA_CERT" \
    -CAkey "$CA_KEY" \
    -CAcreateserial \
    -out "certs/${USER}.crt" \
    -days 365

  # 4. Добавление пользователя в kubeconfig
  kubectl config set-credentials "$USER" \
    --client-certificate="certs/${USER}.crt" \
    --client-key="certs/${USER}.key"

  # 5. Создание контекста для пользователя
  kubectl config set-context "${USER}-context" \
    --cluster="$CLUSTER_NAME" \
    --user="$USER"

  echo "Пользователь $USER создан."
  echo ""
done

echo "=== Все пользователи созданы ==="
echo "Переключение контекста: kubectl config use-context <user>-context"
