# ☁️ Terraform AWS Infrastructure Automation

This project demonstrates how to **provision and manage AWS infrastructure using Terraform** — implementing the concept of *Infrastructure as Code (IaC)*.  
It automatically creates and manages cloud resources like VPCs, Subnets, Route Tables, Security Groups, and EC2 Instances on AWS.

---

## 🏗️ Project Overview

### 🎯 Goals
- Automate AWS infrastructure provisioning  
- Eliminate manual setup through Terraform modules  
- Maintain version-controlled, reproducible infrastructure

### 🧱 Resources Created
| Resource | Purpose |
|-----------|----------|
| **VPC** | Custom Virtual Private Cloud (10.0.0.0/16) |
| **Subnet** | Public subnet (10.0.1.0/24) |
| **Internet Gateway** | Enables internet connectivity |
| **Route Table** | Routes outbound traffic |
| **Security Group** | Allows inbound SSH (22) and HTTP (80) |
| **EC2 Instance** | Ubuntu server launched inside subnet |
| **S3 Bucket (optional)** | Stores Terraform remote state |

---

## 🧰 Tech Stack
- **Terraform v1.6+**  
- **AWS Provider**  
- **AWS EC2, VPC, S3, IAM**  
- **Linux / CLI**

---

## ⚙️ Prerequisites
Before running this project:
1. AWS account with Access Key & Secret Key  
2. Terraform installed locally (`terraform -v`)  
3. SSH key pair created using  
   ```bash
   ssh-keygen -t rsa -b 4096
   
Project Structure
terraform-aws-project/
├── provider.tf               # AWS provider & backend configuration
├── vpc.tf                    # VPC, Subnet, IGW, Route Table setup
├── ec2.tf                    # EC2 instance & Security Group
├── variables.tf              # Input variable definitions
├── outputs.tf                # Key outputs like public IP
├── terraform-state-backup/   # Backup for state files
└── README.md                 # Documentation

Usage
# 1. Initialize Terraform working directory
terraform init

# 2. Preview planned infrastructure changes
terraform plan

# 3. Apply configuration to create AWS resources
terraform apply -auto-approve

# 4. Verify in AWS Console (EC2, VPC, S3)

# 5. Destroy all resources when no longer needed
terraform destroy -auto-approve
