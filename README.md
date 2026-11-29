# OpsPulse

OpsPulse is a DevOps-focused project demonstrating application containerization, automated CI/CD, GitOps-based Kubernetes deployment, and monitoring.

## Current Implementation

- Built a REST API using Python and FastAPI.
- Added health and application status endpoints.
- Created automated tests using Pytest.
- Containerized the application using Docker.
- Configured a non-root container user.
- Added a Docker health check.

## Technology Stack

- **Application:** Python, FastAPI
- **Testing:** Pytest, HTTPX
- **Containerization:** Docker
- **Version Control:** Git, GitHub

## API Endpoints

| Endpoint | Description |
|---|---|
| `/` | Application information |
| `/health` | Health check |
| `/api/v1/status` | Application status |
| `/docs` | Interactive API documentation |

## Run Locally

Create and activate a virtual environment, then install dependencies:

```bash
pip install -r requirements-dev.txt



