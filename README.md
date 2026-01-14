# MuchTodo Backend DevOps Assessment

This project demonstrates containerization and Kubernetes deployment of the MuchTodo Golang backend API with MongoDB.

---

## Project Structure
```bash
container-assessment/
├── app/                         # Golang application
├── Dockerfile
├── docker-compose.yml
├── .dockerignore
├── kubernetes/
│   ├── namespace.yaml
│   ├── mongodb/
│   │   ├── mongodb-secret.yaml
│   │   ├── mongodb-configmap.yaml
│   │   ├── mongodb-pvc.yaml
│   │   ├── mongodb-deployment.yaml
│   │   └── mongodb-service.yaml
│   ├── backend/
│   │   ├── backend-secret.yaml
│   │   ├── backend-configmap.yaml
│   │   ├── backend-deployment.yaml
│   │   └── backend-service.yaml
│   └── ingress.yaml
├── scripts/
│   ├── docker-build.sh
│   ├── docker-run.sh
│   ├── k8s-deploy.sh
│   └── k8s-cleanup.sh
├── evidence/                    # Screenshots of build & deployment
└── README.md
```
---

```bash
## Prerequisites

If it's your first time, install the following tools on macOS:


brew install docker kubectl kind
```
Also, ensure Docker Desktop is running.

⸻

### Local Golang App Test
1.	Navigate to app folder:
```bash
cd app
```


2.	Set environment variables:
	
```bash
export DB_HOST=localhost
export DB_PORT=27017
export DB_USER=admin
export DB_PASSWORD=password
export DB_NAME=muchtodo
export APP_PORT=3000
```

3.	Run the app locally:
```bash
go run .
```

4. Test health endpoint:
```bash
curl http://localhost:3000/health
```
Expected response:
```bash
{"status":"ok"}
```

⸻

### Docker Setup
1.	Make scripts executable:
```bash
chmod +x scripts/docker-build.sh
chmod +x scripts/docker-run.sh
chmod +x scripts/k8s-deploy.sh
chmod +x scripts/k8s-cleanup.sh
```
2.	Build Docker image:
```bash
./scripts/docker-build.sh
```
3.	Run Docker Compose:
```bash
./scripts/docker-run.sh
```
4.	Verify health endpoint via Docker:
```bash
curl http://localhost:3000/health
```

⸻

### Kubernetes Deployment (Kind)

1.	Create local Kind cluster:
```bash
kind create cluster --name muchtodo
```
2.	Load Docker image into Kind (macOS M3 requirement):
```bash
kind load docker-image muchtodo:latest --name muchtodo
```
3.	Deploy Kubernetes resources:
```bash
./scripts/k8s-deploy.sh
```
4.	Verify pods, deployments, and services:
```bash
kubectl get pods -n muchtodo
kubectl get svc -n muchtodo
kubectl get deployments -n muchtodo
kubectl get ingress -n muchtodo
```
5.	Restart backend if needed:
```bash
kubectl rollout restart deployment backend -n muchtodo
```

⸻

### Access Backend via Port-Forward

For macOS, NodePort may not work automatically. Forward port:
```bash
kubectl port-forward svc/backend 3000:80 -n muchtodo
```
Visit in browser or curl:
```bash
curl http://localhost:3000/health
```

⸻

### Cleanup

To remove Kubernetes resources and cluster:
```bash
./scripts/k8s-cleanup.sh
```

⸻

### Evidence Folder

All screenshots of:
	•	Docker build and compose
	•	Backend health endpoint (curl/browser)
	•	Kind cluster creation
	•	Kubernetes pods, services, deployments
	•	NodePort or port-forward access

Saved under:
```bash
evidence/
```

⸻

### Notes

	•	All environment variables are configurable in docker-compose.yml and Kubernetes secrets/configmaps.
	•	Backend runs on port 3000 and connects to MongoDB using provided credentials.
	•	This README reflects actual command history executed on macOS by me.
