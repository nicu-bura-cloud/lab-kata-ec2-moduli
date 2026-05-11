output "sg_id" {
  description = "ID del Security Group creato"
  value       = aws_security_group.main.id
}