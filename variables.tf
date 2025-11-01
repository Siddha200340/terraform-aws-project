# AWS region where resources will be created
variable "aws_region" {
    description = "AWS region to deploy resources"
    type        = string
    default     = "ap-south-1"
}

# VPC CIDR block
variable "vpc_cidr" {
    description = "CIDR block for the VPC"
    type        = string
    default     = "10.0.0.0/16"
}

# Public subnet CIDR block
variable "public_subnet_cidr" {
    description = "CCIDR block for the public subnet"
    type        = string
    default     = "10.0.1.0/24"
}

# Availability zone
variable "availability_zone" {
    description = "Availability zone for subnet"
    type        = string
    default     = "ap-south-1a"
}

# Key pair name for EC2
variable "key_name" {
    description = "Name of the existing AWS key pair to SSH into EC2 instance"
    type        = string
}

variable "project_name" {
    description = "A short name for my project"
    type        = string
    default      = "terraform-demo"
}