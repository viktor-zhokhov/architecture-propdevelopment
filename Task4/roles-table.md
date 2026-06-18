# Таблица ролей Kubernetes для PropDevelopment

| Роль | Права роли | Группы пользователей |
|------|-----------|---------------------|
| `cluster-admin-role` (ClusterRole) | Полный доступ ко всем ресурсам кластера: pods, deployments, services, secrets, nodes, namespaces, RBAC и т.д. Все операции (get, list, watch, create, update, patch, delete). | DevOps-инженеры, Специалист по ИБ |
| `cluster-operator` (ClusterRole) | Управление рабочими нагрузками: deployments, replicasets, statefulsets, daemonsets, pods, services, configmaps, ingresses, PVC — полный CRUD. Секреты — только чтение (get, list). Nodes — только просмотр. | Инженеры по эксплуатации, Разработчики |
| `cluster-viewer` (ClusterRole) | Только просмотр: pods, deployments, services, configmaps, replicasets, statefulsets, ingresses, PVC, namespaces, nodes, events — get, list, watch. Доступ к секретам запрещён. | Бизнес-аналитики, Менеджеры, Бухгалтеры, Аналитики BI |
