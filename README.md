# Tripare AI - DevOps Assignment

## Overview

This repository contains the solution for the Tripare AI DevOps assignment.

The project demonstrates Infrastructure as Code (Terraform), PostgreSQL database management, Docker Compose, automated seed data generation, backup/restore automation, and CI validation using GitHub Actions.

---

## Project Structure

```
tripare-devops-assignment
│
├── .github/
│   └── workflows/
│       └── terraform.yml
│
├── database/
│   ├── migrations/
│   │   └── 001_create_tables.sql
│   └── seed/
│       └── seed.sql
│
├── infra/
│   ├── envs/
│   │   ├── dev/
│   │   └── prod/
│   │
│   └── modules/
│       ├── network/
│       ├── ecs/
│       └── rds/
│
├── scripts/
│   ├── backup.sh
│   ├── restore.sh
│   └── generate_seed.py
│
├── docker-compose.yml
├── .env.example
├── .gitignore
└── README.md
```

---

# Architecture

```
                Internet
                    │
                    ▼
          Application Load Balancer
                    │
                    ▼
               ECS Cluster
                    │
                    ▼
            PostgreSQL (RDS)

```

---

# Infrastructure

Terraform provisions:

- VPC
- Public Subnets
- Private Subnets
- Internet Gateway
- Route Tables
- ECS Cluster
- Application Load Balancer
- Security Groups
- PostgreSQL RDS

Infrastructure is organized into reusable Terraform modules.

---

# Environments

Two environments are supported.

## Development

- Smaller database instance
- 1-day backup retention
- Deletion protection disabled

## Production

- Larger database instance
- 30-day backup retention
- Deletion protection enabled

---

# Prerequisites

- Terraform
- Docker Desktop
- Python 3
- AWS CLI
- PostgreSQL Docker Image

---

# Environment Variables

Create a `.env` file in the project root.

Example:

```env
POSTGRES_DB=hotel_db
POSTGRES_USER=postgres
POSTGRES_PASSWORD=postgres123
```

---

# Terraform

## Development

```bash
cd infra/envs/dev

terraform init

terraform validate

terraform plan
```

## Production

```bash
cd infra/envs/prod

terraform init

terraform validate

terraform plan
```

---

# Docker

Start PostgreSQL

```bash
docker compose up -d
```

Stop PostgreSQL

```bash
docker compose down
```

---

# Database Migration

The schema is automatically executed when PostgreSQL starts for the first time.

Migration file:

```
database/migrations/001_create_tables.sql
```

---

# Seed Data

Generate sample data

```bash
python scripts/generate_seed.py
```

Import data

Git Bash:

```bash
docker exec -i hotel-postgres psql -U postgres -d hotel_db < database/seed/seed.sql
```

PowerShell:

```powershell
Get-Content .\database\seed\seed.sql -Raw | docker exec -i hotel-postgres psql -U postgres -d hotel_db
```

---

# Backup

Create backup

```bash
./scripts/backup.sh
```

---

# Restore

Restore database

```bash
./scripts/restore.sh backups/<backup-file>.sql
```

---

# CI/CD

GitHub Actions automatically performs:

- Terraform Init
- Terraform Validate
- Terraform Format Check
- Terraform Plan

for both:

- dev
- prod

---

# Design Decisions

- Modular Terraform architecture
- Environment-specific configuration
- Dockerized PostgreSQL
- Automated SQL seed generation using Python
- Indexed database tables for query performance
- Automated backup and restore scripts
- Infrastructure validation using GitHub Actions

---

# Future Improvements

- Remote Terraform backend using S3 and DynamoDB
- ECS Service and Task Definition
- Auto Scaling
- Monitoring using CloudWatch
- Secrets Manager integration
- Multi-stage Docker builds

---

## GitHub Actions

The workflow performs:

- Terraform Init
- Terraform Validate
- Terraform Format Check
- Terraform Plan

> **Note:** The `terraform plan` step requires AWS credentials. Configure the following GitHub Secrets to enable planning in CI:

- AWS_ACCESS_KEY_ID
- AWS_SECRET_ACCESS_KEY
- AWS_DEFAULT_REGION

## Assumptions

- AWS resources were validated using `terraform validate` and `terraform plan`.
- Docker Desktop is installed and running.
- PostgreSQL is executed locally using Docker Compose.
- AWS credentials are expected to be configured locally using `aws configure`.



# Author

Sourav Kumar Negi