
from fastapi import FastAPI
from prometheus_fastapi_instrumentator import Instrumentator

app = FastAPI(
    title="OpsPulse API",
    description="A DevOps monitoring and deployment demo application",
    version="1.0.0"
)

# Enable Prometheus metrics collection
Instrumentator().instrument(app).expose(app)


@app.get("/")
def root():
    return {
        "application": "OpsPulse",
        "message": "OpsPulse API is running"
    }


@app.get("/health")
def health_check():
    return {
        "status": "healthy"
    }


@app.get("/api/v1/status")
def application_status():
    return {
        "application": "OpsPulse",
        "version": "1.0.0",
        "status": "running"
    }
