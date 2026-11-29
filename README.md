# OpsPulse — GitOps-Based Kubernetes Deployment & Monitoring

OpsPulse is a DevOps-focused project demonstrating an end-to-end application delivery workflow using containerization, automated CI/CD, Kubernetes, GitOps, and monitoring.

The project uses a Python FastAPI application and deploys it to a local Kubernetes cluster using Helm and Argo CD. Prometheus collects application metrics, while Grafana provides a monitoring dashboard.

## Architecture

```text
Developer
   |
   v
GitHub Repository
   |
   v
GitHub Actions CI
   |
   +--> Install dependencies
   +--> Run Pytest tests
   +--> Build Docker image
   +--> Scan image with Trivy
   +--> Publish image to GHCR
   |
   v
GitHub Container Registry
   |
   v
Helm Chart in Git Repository
   |
   v
Argo CD (GitOps)
   |
   v
Kubernetes (Kind)
   |
   v
OpsPulse FastAPI Application
   |
   v
Prometheus Metrics
   |
   v
Grafana Dashboard
```

## Project Features

- REST API developed using Python and FastAPI.
- Health check and application status endpoints.
- Prometheus metrics instrumentation.
- Automated API tests using Pytest.
- Docker containerization with a non-root user and health check.
- GitHub Actions CI pipeline.
- Docker image vulnerability scanning using Trivy.
- Container image publishing to GitHub Container Registry (GHCR).
- Kubernetes deployment using Helm.
- GitOps-based deployment and synchronization using Argo CD.
- Application monitoring using Prometheus and Grafana.
- Kubernetes readiness and liveness probes.
- Resource requests and limits configured for application containers.

## Technology Stack

| Category | Technologies |
|---|---|
| Application | Python, FastAPI |
| Testing | Pytest, HTTPX |
| Containerization | Docker |
| CI/CD | GitHub Actions |
| Image Registry | GitHub Container Registry |
| Image Scanning | Trivy |
| Orchestration | Kubernetes, Kind |
| Package Management | Helm |
| GitOps | Argo CD |
| Monitoring | Prometheus, Grafana |
| Version Control | Git, GitHub |

## API Endpoints

| Endpoint | Description |
|---|---|
| `/` | Application information |
| `/health` | Health check |
| `/api/v1/status` | Application status |
| `/metrics` | Prometheus metrics |
| `/docs` | Interactive API documentation |

## Run Locally

### 1. Clone the repository

```bash
git clone https://github.com/GitWithKomal/OpsPulse.git
cd OpsPulse
```

### 2. Create a virtual environment

```bash
python -m venv .venv
```

Activate it:

**Windows CMD**
```cmd
.venv\Scripts\activate
```

**Linux/macOS**
```bash
source .venv/bin/activate
```

### 3. Install dependencies

```bash
pip install -r requirements-dev.txt
```

### 4. Run tests

```bash
python -m pytest -v
```

### 5. Start the API

```bash
uvicorn app.main:app --reload
```

Open:

- API: http://127.0.0.1:8000/
- Health: http://127.0.0.1:8000/health
- API documentation: http://127.0.0.1:8000/docs
- Metrics: http://127.0.0.1:8000/metrics

## Docker

Build the application image:

```bash
docker build -t opspulse-api:local .
```

Run the container:

```bash
docker run -d --name opspulse-api-local -p 8004:8000 opspulse-api:local
```

Verify the application:

```bash
curl http://localhost:8004/health
```

The Docker image uses a non-root application user and includes a health check.

## CI/CD Pipeline

The GitHub Actions workflow is located at:

`.github/workflows/ci.yml`

The pipeline performs the following steps:

1. Checks out the source code.
2. Sets up Python.
3. Installs application and development dependencies.
4. Runs automated Pytest tests.
5. Builds the Docker image.
6. Verifies selected installed Python package versions.
7. Scans the image using Trivy.
8. Authenticates with GitHub Container Registry.
9. Publishes the image with `latest` and commit-specific tags on pushes to `main`.

**Container image registry:**

`ghcr.io/gitwithkomal/opspulse-api`

The Kubernetes deployment uses a commit-specific image tag configured in the Helm values file.

## Kubernetes Deployment

The application runs on a local Kubernetes cluster created using Kind.

The Helm chart is located at:

`helm/opspulse/`

It contains:

- `Chart.yaml`
- `values.yaml`
- `templates/deployment.yaml`
- `templates/service.yaml`

The deployment includes:

- Two application replicas.
- ClusterIP service.
- Readiness and liveness probes.
- CPU and memory requests and limits.
- Configurable container image repository and tag.

Validate the Helm chart:

```bash
helm lint ./helm/opspulse
```

Render the Kubernetes manifests:

```bash
helm template opspulse ./helm/opspulse
```

## GitOps with Argo CD

Argo CD continuously monitors the GitHub repository and synchronizes the Kubernetes resources with the desired configuration stored in Git.

The application configuration is defined in:

`argocd/opspulse-monitoring.yaml`

The main application uses the Helm chart at:

`helm/opspulse`

Configured GitOps capabilities:

- Automated synchronization.
- Automatic pruning of removed resources.
- Self-healing of configuration drift.

The monitoring stack is managed through a separate Argo CD Application.

This keeps application deployment and monitoring resources independently managed through GitOps.

### Argo CD Applications

Both the OpsPulse API and monitoring applications are synchronized and healthy in the local Kubernetes cluster.

![Argo CD Applications](screenshots/argocd-applications.png)

## Monitoring with Prometheus and Grafana

Prometheus and Grafana run inside the Kubernetes cluster in the `monitoring` namespace.

### Prometheus

Prometheus scrapes application metrics from:

`opspulse-api.opspulse.svc.cluster.local:8000/metrics`

Scrape interval: 15 seconds.

The monitoring configuration is stored in:

`k8s/monitoring/prometheus-config.yaml`

### Prometheus Metrics Collection

Prometheus successfully scrapes the OpsPulse API metrics endpoint and tracks application request rates.

![Prometheus Targets and Metrics](screenshots/prometheus-targets.png)

### Grafana

Grafana uses the provisioned Prometheus data source to visualize application metrics.

The monitoring dashboard contains four panels:

1. **API Request Rate by Endpoint** — tracks requests per second.
2. **API Response Latency (p95)** — measures the 95th-percentile response latency.
3. **API Availability** — displays whether the Prometheus API target is reachable.
4. **Total API Requests by Endpoint** — displays cumulative request counts.

### Grafana Monitoring Dashboard

The dashboard visualizes API request rate, p95 response latency, API availability, and total requests by endpoint.

![OpsPulse Grafana Monitoring Dashboard](screenshots/grafana-dashboard_1.png)

### Example PromQL Queries

Request rate by endpoint:

```promql
sum by (handler) (
  rate(http_requests_total{job="opspulse-api"}[5m])
)
```

95th-percentile response latency:

```promql
histogram_quantile(
  0.95,
  sum by (le) (
    rate(http_request_duration_highr_seconds_bucket{job="opspulse-api"}[5m])
  )
)
```

API availability:

```promql
up{job="opspulse-api"}
```

Total requests by endpoint:

```promql
sum by (handler) (
  http_requests_total{job="opspulse-api"}
)
```

## Useful Kubernetes Commands

Check cluster nodes:

```bash
kubectl get nodes
```

Check application pods:

```bash
kubectl get pods -n opspulse
```

Check monitoring pods:

```bash
kubectl get pods -n monitoring
```

Check Argo CD applications:

```bash
kubectl get applications -n argocd
```

Check services:

```bash
kubectl get services -n opspulse
kubectl get services -n monitoring
```

## Accessing the Monitoring Tools

Use Kubernetes port forwarding to access the services locally:

**Prometheus**
```bash
kubectl port-forward -n monitoring service/prometheus 9090:9090
```

Open: http://127.0.0.1:9090

**Grafana**
```bash
kubectl port-forward -n monitoring service/grafana 3000:3000
```

Open: http://127.0.0.1:3000

**Argo CD**
```bash
kubectl port-forward svc/argocd-server -n argocd 8080:443
```

Open: https://127.0.0.1:8080

## Repository Structure

```text
OpsPulse/
│
├── .github/
│   └── workflows/
│       └── ci.yml
│
├── app/
│   └── main.py
│
├── tests/
│   └── test_main.py
│
├── helm/
│   └── opspulse/
│       ├── Chart.yaml
│       ├── values.yaml
│       └── templates/
│           ├── deployment.yaml
│           └── service.yaml
│
├── k8s/
│   └── monitoring/
│       ├── namespace.yaml
│       ├── prometheus-config.yaml
│       ├── prometheus.yaml
│       └── grafana.yaml
│
├── argocd/
│   └── opspulse-monitoring.yaml
|
├── screenshots/
│   ├── argocd-applications.png
│   ├── grafana-dashboard_1.png
│   └── prometheus-targets.png
|
├── Dockerfile
├── requirements.txt
├── requirements-dev.txt
├── .gitignore
└── README.md
```

## Project Verification

The following components have been deployed and verified:

- Automated API tests passing.
- Docker image built and published to GHCR.
- Kubernetes application deployment running with two replicas.
- Argo CD application synchronization successful.
- Prometheus successfully scraping the OpsPulse API.
- Grafana successfully querying Prometheus.
- Four monitoring dashboard panels created.
- Application and monitoring Argo CD Applications reporting `Synced` and `Healthy`.

---

**Repository:** [GitHub — OpsPulse](https://github.com/GitWithKomal/OpsPulse)
