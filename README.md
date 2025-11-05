# ☸️ Terraform EKS & VPC Project — by Muhammad Uzair Saeedi

This project demonstrates how to **provision an Amazon EKS (Elastic Kubernetes Service) cluster** using Terraform along with a **custom VPC configuration**.  
It follows Infrastructure as Code (IaC) principles to create a **modular**, **scalable**, and **automated** setup for Kubernetes cluster deployment on AWS.

---

## 🧭 Table of Contents

1. [Project Overview](#project-overview)
2. [Folder Structure](#folder-structure)
3. [Modules Used](#modules-used)
4. [Configuration Details](#configuration-details)
5. [How to Run](#how-to-run)
6. [Outputs](#outputs)
7. [Author](#author)

---

## 🚀 Project Overview

The goal of this Terraform project is to **deploy an AWS EKS Cluster** inside a **custom VPC** with public, private, and intra subnets.  
It automates the setup of both networking and Kubernetes infrastructure with reusable Terraform modules.

**Features include:**
- AWS VPC creation (public, private, and intra subnets)
- EKS Cluster setup with managed node groups
- Add-ons like CoreDNS, kube-proxy, VPC CNI, and Pod Identity Agent
- Spot instances for cost optimization
- Public control plane access enabled
- Environment-specific tagging (e.g., Dev)

---

## 📁 Folder Structure

```
.terraform/
├── eks.tf
├── locals.tf
├── provider.tf
├── terraform.tf
└── vpc.tf
```

Each file serves a specific purpose:

| File | Description |
|------|--------------|
| **eks.tf** | Contains the configuration for creating the EKS cluster using the official Terraform AWS EKS module. |
| **locals.tf** | Defines reusable variables such as region, VPC CIDR, subnet configuration, and environment. |
| **provider.tf** | Specifies the AWS provider and its version. |
| **terraform.tf** | Manages required providers and backend settings. |
| **vpc.tf** | Configures the VPC, subnets, and related networking resources. |
| **terraform.tfstate / .backup** | Store the current state of deployed infrastructure. |
| **.terraform.lock.hcl** | Dependency lock file ensuring consistent provider versions. |

---

## 🧩 Modules Used

### 1. **VPC Module**
Source: [terraform-aws-modules/vpc/aws](https://registry.terraform.io/modules/terraform-aws-modules/vpc/aws)

Creates a custom Virtual Private Cloud with:
- Private, Public, and Intra subnets
- NAT Gateway and VPN Gateway
- CIDR: `10.0.0.0/16`

### 2. **EKS Module**
Source: [terraform-aws-modules/eks/aws](https://registry.terraform.io/modules/terraform-aws-modules/eks/aws)

Creates a managed EKS cluster with:
- Kubernetes version: **1.33**
- Spot-based managed node group (`t2.medium`)
- Auto-scaling (min: 2, max: 3, desired: 2)
- Public endpoint access
- Add-ons (CoreDNS, kube-proxy, VPC-CNI, Pod Identity Agent)

---

## ⚙️ Configuration Details

| Parameter | Description | Value |
|------------|--------------|-------|
| **Region** | AWS region for resources | `us-east-1` |
| **Cluster Name** | Name of EKS cluster | `uzair-eks-cluster` |
| **VPC CIDR** | Main VPC CIDR range | `10.0.0.0/16` |
| **Environment** | Deployment environment | `dev` |
| **Instance Type** | Node group instance | `t2.medium (SPOT)` |

---

## 🧠 How to Run

### Prerequisites
- Terraform ≥ 1.5
- AWS CLI configured with credentials
- IAM user/role with EKS & VPC permissions

### Steps
```bash
# 1️⃣ Initialize Terraform
terraform init

# 2️⃣ Validate configuration
terraform validate

# 3️⃣ See what will be created
terraform plan

# 4️⃣ Apply configuration
terraform apply -auto-approve

# 5️⃣ (Optional) Destroy all resources
terraform destroy -auto-approve
```

---

## 📤 Outputs (Expected)

After successful deployment:
- EKS Cluster endpoint
- VPC ID and subnet IDs
- Node group info
- Cluster security group

---

## 👨‍💻 Author

**Muhammad Uzair Saeedi**  
📍 *Cloud & DevOps Enthusiast*  
🌐 [GitHub Profile](https://github.com/your-github-username)  
🕸️ Terraform | AWS | Kubernetes | CI/CD | Docker  

---

### 🏁 Summary

This project demonstrates how to build a **production-ready AWS EKS cluster** with a **custom VPC** using **Terraform modules**.  
It’s ideal for anyone learning **Infrastructure as Code (IaC)**, **AWS networking**, or **Kubernetes automation**.
