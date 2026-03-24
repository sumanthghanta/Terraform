output "aws_public_ip" {
  description = "Public IP of the AWS EC2 instance."
  value       = aws_instance.web.public_ip
}

output "aws_public_url" {
  description = "HTTP URL of the AWS EC2 instance."
  value       = "http://${aws_instance.web.public_ip}"
}

output "aws_ssh_command" {
  description = "SSH command for the AWS EC2 instance."
  value       = "ssh ec2-user@${aws_instance.web.public_ip}"
}

output "azure_public_ip" {
  description = "Public IP of the Azure VM."
  value       = azurerm_public_ip.main.ip_address
}

output "azure_public_url" {
  description = "HTTP URL of the Azure VM."
  value       = "http://${azurerm_public_ip.main.ip_address}"
}

output "azure_ssh_command" {
  description = "SSH command for the Azure VM."
  value       = "ssh ${var.azure_admin_username}@${azurerm_public_ip.main.ip_address}"
}

output "generated_private_key_pem" {
  description = "Generated private key when ssh_public_key is not provided."
  value       = local.effective_private_key
  sensitive   = true
}
