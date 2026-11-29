
from fastapi import FastAPI

app = FastAPI(
    title="OpsPulse API",
    description="A DevOps monitoring and deployment demo application",
    version="1.0.0"
)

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