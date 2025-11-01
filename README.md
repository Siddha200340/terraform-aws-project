# Terraform AWS Infrastructure Project

This project demonstrates how to provision and manage AWS infrastructure using **Terraform** — an Infrastructure as Code (IaC) tool.  
It automates the creation of a **VPC**, **subnet**, **security group**, **Internet Gateway**, and an **EC2 instance** within AWS.

---

## 🏗️ Project Overview

### Resources Created
- **VPC** — Custom Virtual Private Cloud (`10.0.0.0/16`)
- **Subnet** — Public subnet (`10.0.1.0/24`)
- **Internet Gateway** — Enables internet access for the VPC
- **Route Table** — Routes traffic from subnet to the internet
- **Security Group** — Allows SSH (port 22) and HTTP (port 80)
- **EC2 Instance** — Ubuntu server running in the subnet with a public IP

---

## 🧰 Tech Stack

- **Terraform v1.6+**
- **AWS Provider**
- **AWS EC2, VPC, S3 (for remote backend)**

---

## ⚙️ Prerequisites

Before running this project, make sure you have:
- An **AWS account**
- **IAM credentials** (Access key & Secret key)
- **Terraform** installed on your system
- An existing **SSH key pair** (or create one using `ssh-keygen -t rsa -b 4096`)

---

## 🚀 Usage

1. **Initialize Terraform**
   ```bash
   terraform init
terraform-aws-project/
├── .git/                         # Git repository data
├── .gitignore                    # Ignore sensitive & state files
├── .terraform/                   # Terraform working directory
├── .terraform.lock.hcl           # Provider dependency lock file
├── ec2.tf                        # Security Group + EC2 instance configuration
├── provider.tf                   # AWS provider & backend configuration
├── variables.tf                  # Input variable definitions
├── vpc.tf                        # VPC, Subnet, IGW, Route Table setup
├── terraform-state-backup/       # Backup folder for state files
│   ├── terraform.tfstate
│   └── terraform.tfstate.backup
└── README.md                     # Project documentation

