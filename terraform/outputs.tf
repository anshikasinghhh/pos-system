output "smartpos_instance_id" {
  description = "ID of the SmartPOS EC2 instance"
  value       = aws_instance.smartpos.id
}

output "smartpos_public_ip" {
  description = "Public IP address of the SmartPOS EC2 instance"
  value       = aws_instance.smartpos.public_ip
}

output "smartpos_private_ip" {
  description = "Private IP address of the SmartPOS EC2 instance"
  value       = aws_instance.smartpos.private_ip
}

output "nagios_instance_id" {
  description = "ID of the Nagios monitoring EC2 instance"
  value       = aws_instance.nagios.id
}

output "nagios_public_ip" {
  description = "Public IP address of the Nagios monitoring EC2 instance"
  value       = aws_instance.nagios.public_ip
}

output "nagios_private_ip" {
  description = "Private IP address of the Nagios monitoring EC2 instance"
  value       = aws_instance.nagios.private_ip
}
