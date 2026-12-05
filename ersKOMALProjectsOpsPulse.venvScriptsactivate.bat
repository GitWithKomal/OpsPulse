[1mdiff --git a/app/main.py b/app/main.py[m
[1mindex bbfc501..bd84862 100644[m
[1m--- a/app/main.py[m
[1m+++ b/app/main.py[m
[36m@@ -8,7 +8,6 @@[m [mapp = FastAPI([m
     version="1.0.0"[m
 )[m
 [m
[31m-# Enable Prometheus metrics collection[m
 Instrumentator().instrument(app).expose(app)[m
 [m
 [m
[1mdiff --git a/k8s/deployment.yaml b/k8s/deployment.yaml[m
[1mindex 44a89ab..4d12f0c 100644[m
[1m--- a/k8s/deployment.yaml[m
[1m+++ b/k8s/deployment.yaml[m
[36m@@ -1,4 +1,3 @@[m
[31m-[m
 apiVersion: apps/v1[m
 kind: Deployment[m
 metadata:[m
[1mdiff --git a/k8s/monitoring/grafana.yaml b/k8s/monitoring/grafana.yaml[m
[1mindex abc0cf8..9d1822c 100644[m
[1m--- a/k8s/monitoring/grafana.yaml[m
[1m+++ b/k8s/monitoring/grafana.yaml[m
[36m@@ -82,4 +82,4 @@[m [mspec:[m
     - name: web[m
       port: 3000[m
       targetPort: web[m
[31m-      protocol: TCP[m
\ No newline at end of file[m
[32m+[m[32m      protocol: TCP[m
[1mdiff --git a/k8s/service.yaml b/k8s/service.yaml[m
[1mindex 1c7310d..8a6d4da 100644[m
[1m--- a/k8s/service.yaml[m
[1m+++ b/k8s/service.yaml[m
[36m@@ -1,4 +1,3 @@[m
[31m-[m
 apiVersion: v1[m
 kind: Service[m
 metadata:[m
