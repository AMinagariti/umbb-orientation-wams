# UMBB Orientation Portal — Pipeline Microservices Complet (WAMS 2026)

Projet complet conforme à 100 % aux exigences du cahier des charges **WAMS (ING4-GL, Semestre 7)** :

| Exigence WAMS | Composant Implémenté | Port / Accès |
| :--- | :--- | :--- |
| **2.1 Application REST métier** | `django-api` (CRUD Facultés, Départements, Spécialités, Modules + Swagger) | Via Traefik `http://localhost/api/` |
| **2.2 Service d'authentification** | `django-auth` (JWT SimpleJWT + rôles/permissions) | Via Traefik `http://localhost/api/auth/` |
| **2.3 Application UI/UX** | `ui-service` (`index.html`, `faculties.html`, `faculty.html`, `admin.html`) | Via Traefik `http://localhost/` |
| **2.4 Communication asynchrone** | `rabbitmq` + `django-worker` (file durable `umbb_catalog_events`) | RabbitMQ UI : `http://localhost:15672` |
| **2.5 Service Registry / Discovery** | `consul` (auto-enregistrement + healthchecks `/health` sur chaque service) | Consul UI : `http://localhost:8500` |
| **2.6 Reverse Proxy / Load Balancer** | `traefik` (routage dynamique connecté au Consul Catalog) | Gateway : `http://localhost:80` / Dashboard : `:8081` |
| **2.7 Déploiement multi-serveurs** | 5 fichiers Compose modulaires dans `deploy/multi-server/` | Voir `deploy/multi-server/DEPLOY_MULTI_SERVER.md` |

## Lancement complet (Docker + Traefik + Consul + RabbitMQ)

```bash
docker compose up -d --build
```

Accès unifié via **Traefik** :
- **Portail Étudiant :** `http://localhost/index.html`
- **Console Admin :** `http://localhost/admin.html` (`admin` / `Strong#UMBB#2026$Secret!`)
- **Documentation Swagger API :** `http://localhost/api/docs/`
- **Consul Service Registry :** `http://localhost:8500`
- **Traefik Load Balancer Dashboard :** `http://localhost:8081`
- **RabbitMQ Management :** `http://localhost:15672` (`guest` / `guest`)

### Test de montée en charge (Load Balancing Traefik + Consul)
```bash
docker compose up -d --scale django-api=2
./verify-wams-pipeline.sh
```
