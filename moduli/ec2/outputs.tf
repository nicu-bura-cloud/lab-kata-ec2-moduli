output "instance_id" {
  description = "ID dell'istanza EC2"
  value       = aws_instance.main.id
}

output "public_ip" {
  description = "IP pubblico per collegarsi in SSH"
  value       = aws_instance.main.public_ip
}