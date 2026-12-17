# DevOps Production Platform

An end-to-end DevOps learning and implementation project built on AWS EC2.

## Project Objective

Build an automated deployment and infrastructure management platform using practical DevOps tools and workflows.

## Infrastructure

- AWS EC2
- Ubuntu Server 24.04 LTS
- Linux administration
- Git and GitHub

## Planned Technology Stack

| Area | Technologies |
|---|---|
| Cloud | AWS EC2, IAM, VPC, EBS |
| Version Control | Git, GitHub |
| Containers | Docker, Docker Compose |
| CI/CD | GitHub Actions |
| Infrastructure as Code | Terraform |
| Web Server | Nginx |
| Orchestration | Kubernetes (k3s) |
| Monitoring | Prometheus, Grafana |
| Automation | Bash, Cron |
| Security | Trivy, IAM, Linux permissions |

## Project Structure

- app/ - Application source code
- docker/ - Dockerfiles and Compose configuration
- kubernetes/ - Kubernetes manifests
- terraform/ - Infrastructure as Code
- scripts/ - Bash automation
- monitoring/ - Monitoring configuration
- nginx/ - Reverse proxy configuration
- backups/ - Backup and recovery files
- documentation/ - Project documentation

## Deployment Architecture

GitHub -> GitHub Actions -> Docker Build -> AWS EC2 -> Nginx and Application

## Current Status

Phase 1: AWS EC2 provisioning and Linux foundation.

## Important Note

This is a hands-on DevOps learning project. The single-server architecture is intended for learning and testing, not high-availability production workloads.
# devops-bootcamp
