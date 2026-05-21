# ── VPC Module ──────────────────────────────────────────────
module "vpc" {
  source = "./modules/vpc"

  project_name         = var.project_name
  environment          = var.environment
  vpc_cidr             = var.vpc_cidr
  availability_zones   = var.availability_zones
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
}

# ── Security Module ─────────────────────────────────────────
module "security" {
  source = "./modules/security"

  project_name = var.project_name
  environment  = var.environment
  vpc_id       = module.vpc.vpc_id
  vpc_cidr     = var.vpc_cidr
}

# ── EKS Module ──────────────────────────────────────────────
module "eks" {
  source = "./modules/eks"

  project_name           = var.project_name
  environment            = var.environment
  eks_cluster_name       = var.eks_cluster_name
  eks_cluster_version    = var.eks_cluster_version
  eks_node_instance_type = var.eks_node_instance_type
  eks_node_desired_size  = var.eks_node_desired_size
  eks_node_min_size      = var.eks_node_min_size
  eks_node_max_size      = var.eks_node_max_size
  private_subnet_ids     = module.vpc.private_subnet_ids
  eks_cluster_sg_id      = module.security.eks_cluster_sg_id
}

# ── RDS Module ──────────────────────────────────────────────
module "rds" {
  source = "./modules/rds"

  project_name       = var.project_name
  environment        = var.environment
  rds_instance_class = var.rds_instance_class
  rds_db_name        = var.rds_db_name
  rds_username       = var.rds_username
  rds_password       = var.rds_password
  private_subnet_ids = module.vpc.private_subnet_ids
  rds_sg_id          = module.security.rds_sg_id
}

# ── ECR Module ──────────────────────────────────────────────
module "ecr" {
  source = "./modules/ecr"

  project_name = var.project_name
  environment  = var.environment
}

# ── Jenkins Module ──────────────────────────────────────────
module "jenkins" {
  source = "./modules/jenkins"

  project_name          = var.project_name
  environment           = var.environment
  jenkins_instance_type = var.jenkins_instance_type
  bastion_instance_type = var.bastion_instance_type
  key_pair_name         = var.key_pair_name
  public_subnet_ids     = module.vpc.public_subnet_ids
  private_subnet_ids    = module.vpc.private_subnet_ids
  bastion_sg_id         = module.security.bastion_sg_id
  jenkins_sg_id         = module.security.jenkins_sg_id
}
