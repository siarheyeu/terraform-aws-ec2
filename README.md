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
