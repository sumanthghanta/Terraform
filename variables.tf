variable "project_name" {
  description = "Project name used in resource naming."
  type        = string
  default     = "multicloud"
}

variable "environment" {
  description = "Environment name used in resource naming."
  type        = string
  default     = "dev"
}

variable "admin_allowed_cidrs" {
  description = "CIDR blocks allowed to access SSH."
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "ssh_public_key" {
  description = "Existing SSH public key in OpenSSH format. Leave empty to let Terraform generate one."
  type        = string
  default     = ""
  sensitive   = true
}

variable "aws_region" {
  description = "AWS region for AWS resources."
  type        = string
  default     = "us-east-1"
}

variable "aws_vpc_cidr" {
  description = "CIDR block for the AWS VPC."
  type        = string
  default     = "10.10.0.0/16"
}

variable "aws_public_subnet_cidr" {
  description = "CIDR block for the AWS public subnet."
  type        = string
  default     = "10.10.1.0/24"
}

variable "aws_instance_type" {
  description = "EC2 instance type."
  type        = string
  default     = "t3.micro"
}

variable "azure_subscription_id" {
  description = "Azure subscription ID."
  type        = string
}

variable "azure_location" {
  description = "Azure region for Azure resources."
  type        = string
  default     = "East US"
}

variable "azure_vnet_cidr" {
  description = "CIDR block for the Azure virtual network."
  type        = string
  default     = "10.20.0.0/16"
}

variable "azure_subnet_cidr" {
  description = "CIDR block for the Azure subnet."
  type        = string
  default     = "10.20.1.0/24"
}

variable "azure_vm_size" {
  description = "Azure VM size."
  type        = string
  default     = "Standard_B1s"
}

variable "azure_admin_username" {
  description = "Admin username for the Azure Linux VM."
  type        = string
  default     = "azureuser"
}
