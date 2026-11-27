# 🚀 Terraform AWS EC2 Infrastructure

![Terraform](https://img.shields.io/badge/Terraform-%3E%3D%201.6.0-7B42BC?logo=terraform&logoColor=white)
![AWS](https://img.shields.io/badge/AWS-Cloud-FF9900?logo=amazonaws&logoColor=white)
![GitHub Actions](https://img.shields.io/badge/CI-GitHub%20Actions-2088FF?logo=github-actions&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-green)

A production-ready, modular Infrastructure as Code (IaC) project to deploy a highly available AWS environment with EC2 instances, custom VPC, and secure networking.

This repository follows Terraform best practices: separation of environments, remote state management, and automated CI checks.

## 📐 Architecture

```mermaid
graph TD
    User((User)) -->|SSH / HTTP| IGW[Internet Gateway]
    
    subgraph AWS Cloud
        subgraph VPC
            IGW --> Subnet[Public Subnet]
            Subnet --> SG[Security Group]
            SG --> EC2[EC2 Instance]
        end
    end
    
    style EC2 fill:#ff9900,stroke:#333,stroke-width:2px
    style VPC fill:#f9f9f9,stroke:#232f3e,stroke-width:2px
```

✨ Features
Modular Design: Reusable network and ec2 modules.

Multi-Environment: Pre-configured dev and prod environments.

Remote State: S3 backend with DynamoDB locking for state safety.

CI/CD Ready: GitHub Actions workflow for fmt, validate, and plan.

Security: Custom Security Groups, isolated VPC.

📂 Project Structure
```
terraform-aws-ec2/
├── .github/workflows/    # CI/CD pipeline (GitHub Actions)
├── environments/         # Environment-specific configurations
│   ├── dev/              # Development environment (main.tf, backend.tf)
│   └── prod/             # Production environment
├── modules/              # Reusable Terraform modules
│   ├── network/          # VPC, Subnets, IGW, Route Tables
│   └── ec2/              # EC2 Instances, Security Groups
├── .gitignore            # Ignores state files and .terraform directories
└── README.md
```
## 🛠️ Prerequisites

Before you begin, ensure you have the following installed:
- [Terraform](https://developer.hashicorp.com/terraform/downloads) (>= 1.6.0)
- [AWS CLI](https://aws.amazon.com/cli/) (configured with `aws configure`)
- An AWS Account with permissions to create VPCs, EC2, S3, and DynamoDB.

## 🚦 Getting Started

### 1. Bootstrap Remote State (One-time setup)

Terraform needs an S3 bucket to store the `.tfstate` file and a DynamoDB table for state locking. Create them manually in AWS (or via a bootstrap script):

- **S3 Bucket:** `your-unique-terraform-state-bucket` (enable versioning)
- **DynamoDB Table:** `terraform-locks` (Partition key: `LockID`, type: String)

*Note: Update the `bucket` and `dynamodb_table` values in `environments/dev/backend.tf` to match your resources.*

### 2. Deploy the Infrastructure

Navigate to the `dev` environment:

```bash
cd environments/dev
```

Initialize Terraform (downloads providers and connects to backend):

```bash
terraform init
```

Review the execution plan:

```bash
terraform plan
```

Apply the configuration:

```bash
terraform apply -auto-approve
```

### 3. Destroy Infrastructure

To avoid AWS charges, tear down the environment when you're done:

```bash
terraform destroy -auto-approve
```

## 🤖 CI/CD Pipeline

This project includes a GitHub Actions workflow (`.github/workflows/terraform.yml`) that triggers on Pull Requests to the `main` branch. It performs the following checks:

1. `terraform fmt -check` (Ensures code formatting)
2. `terraform init` (Initializes the backend)
3. `terraform validate` (Validates syntax)
4. `terraform plan` (Generates a speculative plan)

*To enable AWS authentication in GitHub Actions, configure [OpenID Connect (OIDC)](https://docs.github.com/en/actions/deployment/security-hardening-your-deployments/configuring-openid-connect-in-amazon-web-services) and update the `role-to-assume` in the workflow file.*

## ⚠️ Security Warning

**Never commit `terraform.tfstate` or `.terraform` directories to version control.**

The provided `.gitignore` handles this, but always double-check before pushing. For production environments, ensure SSH access (port 22) in the Security Group is restricted to your specific IP address, not `0.0.0.0/0`.
⚠️ Security Warning
Never commit terraform.tfstate or .terraform directories to version control.

The provided .gitignore handles this, but always double-check before pushing. For production environments, ensure SSH access (port 22) in the Security Group is restricted to your specific IP address, not 0.0.0.0/0.
