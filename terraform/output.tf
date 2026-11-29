output "jenkins_public_ip" {
  description = "Public IP of the Jenkins Server"
  value       = aws_instance.jenkins_server.public_ip
}

output "jenkins_private_ip" {
  description = "Private IP of the Jenkins Server"
  value       = aws_instance.jenkins_server.private_ip
}

output "app_servers_private_ips" {
  description = "Private IPs of the 2 Application Servers"
  value       = aws_instance.app_servers[*].private_ip
}

output "monitoring_private_ip" {
  description = "Private IP of the Monitoring/Support Server"
  value       = aws_instance.monitoring_server.private_ip
}
