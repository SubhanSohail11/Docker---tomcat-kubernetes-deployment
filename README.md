# Tomcat on Kubernetes (CentOS-Based Image)

This project provides a hardened Docker image running Apache Tomcat on CentOS, along with Kubernetes manifests that follow container security best practices. The setup includes a non-root container, restricted permissions, liveness/readiness probes, and optional network and pod security policies.

## What's Included

- **Dockerfile**  
  CentOS-based Tomcat image, runs as a non-root user, removes default Tomcat apps, and exposes only port 8080.

- **Kubernetes Deployment**  
  Runs Tomcat with securityContext settings, resource limits, and health probes.

- **Kubernetes Service**  
  Exposes the application internally or externally depending on the service type.

- **NetworkPolicy**  
  Restricts inbound traffic to only the Tomcat service.

- **Pod Security Standards (PSS) Policy**  
  Ensures pods comply with Kubernetes "restricted" security guidelines.

- **CI/CD Pipeline (GitHub Actions)**  
  Builds and pushes the Docker image automatically.
