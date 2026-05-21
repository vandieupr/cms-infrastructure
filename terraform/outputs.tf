# ── VPC Outputs ─────────────────────────────────────────────
output "vpc_id" {
  description = "VPC ID"
  value       = module.vpc.vpc_id
}

output "public_subnet_ids" {
  description = "Public Subnet IDs"
  value       = module.vpc.public_subnet_ids
}

output "private_subnet_ids" {
  description = "Private Subnet IDs"
  value       = module.vpc.private_subnet_ids
}

# ── EKS Outputs ─────────────────────────────────────────────
output "eks_cluster_name" {
  description = "EKS Cluster name"
  value       = module.eks.cluster_name
}

output "eks_cluster_endpoint" {
  description = "EKS Cluster endpoint"
  value       = module.eks.cluster_endpoint
}

# ── RDS Outputs ─────────────────────────────────────────────
output "rds_endpoint" {
  description = "RDS PostgreSQL endpoint"
  value       = module.rds.rds_endpoint
}

# ── ECR Outputs ─────────────────────────────────────────────
output "ecr_frontend_url" {
  description = "ECR Frontend repository URL"
  value       = module.ecr.frontend_repo_url
}

output "ecr_backend_url" {
  description = "ECR Backend repository URL"
  value       = module.ecr.backend_repo_url
}

# ── Jenkins Outputs ─────────────────────────────────────────
output "bastion_public_ip" {
  description = "Bastion Host public IP"
  value       = module.jenkins.bastion_public_ip
}

output "jenkins_master_ip" {
  description = "Jenkins Master private IP"
  value       = module.jenkins.jenkins_master_private_ip
}

output "jenkins_agent_ip" {
  description = "Jenkins Agent private IP"
  value       = module.jenkins.jenkins_agent_private_ip
}
