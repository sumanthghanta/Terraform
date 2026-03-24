# Multicloud Terraform

This Terraform project provisions a small baseline stack in both AWS and Azure:

- AWS: VPC, public subnet, internet gateway, route table, security group, key pair, and one Amazon Linux EC2 instance running NGINX.
- Azure: resource group, virtual network, subnet, network security group, public IP, NIC, and one Ubuntu Linux VM running NGINX.

## Prerequisites

- Terraform `>= 1.5`
- AWS credentials available to the AWS provider
- Azure credentials available to the AzureRM provider
- An Azure subscription ID

## Files

- `main.tf`: providers and infrastructure resources
- `variables.tf`: configurable input variables
- `outputs.tf`: public IPs, URLs, SSH commands, and generated private key output
- `terraform.tfvars.example`: example values to copy into `terraform.tfvars`

## Usage

1. Copy `terraform.tfvars.example` to `terraform.tfvars`.
2. Set `azure_subscription_id`.
3. Tighten `admin_allowed_cidrs` to your real IP instead of leaving SSH open broadly.
4. Optionally set `ssh_public_key`; if you leave it empty Terraform generates a keypair and exposes the private key as a sensitive output.
5. Run:

```bash
terraform init
terraform plan
terraform apply
```

## Notes

- AWS SSH username: `ec2-user`
- Azure SSH username defaults to `azureuser`
- Both instances install and serve a simple NGINX landing page on port `80`
- The generated private key is stored in Terraform state if you do not provide `ssh_public_key`
