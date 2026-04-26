variable "aws_region" {
  description = "The AWS region to create resources in"
  default     = "ap-southeast-2"
}

variable "project_name" {
  description = "The name of the project"
  default     = "Terraform-Project001"
}

variable "vpc_cidr_block" {
  description = "The CIDR block for the VPC"
  default     = "192.168.100.0/24"
}

variable "subnet_cidr_block" {
  description = "The CIDR block for the subnet"
  default     = "192.168.200.0/24"
}

variable "instance_type" {
  description = "The type of EC2 instance to create"
  default     = "t3.micro"
}

variable "ssh_allowed_ip" {
    type       = string
  description = "Your public IP address with CIDR notation (e.g., 192.200.1/24)"
}