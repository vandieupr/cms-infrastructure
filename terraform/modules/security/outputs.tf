output "bastion_sg_id"     { value = aws_security_group.bastion.id }
output "jenkins_sg_id"     { value = aws_security_group.jenkins.id }
output "eks_cluster_sg_id" { value = aws_security_group.eks_cluster.id }
output "eks_nodes_sg_id"   { value = aws_security_group.eks_nodes.id }
output "rds_sg_id"         { value = aws_security_group.rds.id }
output "alb_sg_id"         { value = aws_security_group.alb.id }
