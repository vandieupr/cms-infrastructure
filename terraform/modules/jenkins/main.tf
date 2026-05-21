# ── Lấy AMI Amazon Linux 2023 mới nhất ─────────────────────
data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

# ── Bastion Host (Public Subnet AZ-a) ──────────────────────
resource "aws_instance" "bastion" {
  ami                         = data.aws_ami.amazon_linux.id
  instance_type               = var.bastion_instance_type
  subnet_id                   = var.public_subnet_ids[0]
  vpc_security_group_ids      = [var.bastion_sg_id]
  key_name                    = var.key_pair_name
  associate_public_ip_address = true

  tags = {
    Name        = "${var.project_name}-bastion"
    Environment = var.environment
  }
}

# ── Jenkins Master (Private Subnet AZ-a) ───────────────────
resource "aws_instance" "jenkins_master" {
  ami                    = data.aws_ami.amazon_linux.id
  instance_type          = var.jenkins_instance_type
  subnet_id              = var.private_subnet_ids[0]
  vpc_security_group_ids = [var.jenkins_sg_id]
  key_name               = var.key_pair_name

  root_block_device {
    volume_size = 30
    volume_type = "gp3"
  }

  tags = {
    Name        = "${var.project_name}-jenkins-master"
    Environment = var.environment
    Role        = "jenkins-master"
  }
}

# ── Jenkins Agent (Private Subnet AZ-a) ────────────────────
resource "aws_instance" "jenkins_agent" {
  ami                    = data.aws_ami.amazon_linux.id
  instance_type          = var.jenkins_instance_type
  subnet_id              = var.private_subnet_ids[0]
  vpc_security_group_ids = [var.jenkins_sg_id]
  key_name               = var.key_pair_name

  root_block_device {
    volume_size = 30
    volume_type = "gp3"
  }

  tags = {
    Name        = "${var.project_name}-jenkins-agent"
    Environment = var.environment
    Role        = "jenkins-agent"
  }
}
