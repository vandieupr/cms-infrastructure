output "bastion_public_ip"      { value = aws_instance.bastion.public_ip }
output "jenkins_master_private_ip" { value = aws_instance.jenkins_master.private_ip }
output "jenkins_agent_private_ip"  { value = aws_instance.jenkins_agent.private_ip }
