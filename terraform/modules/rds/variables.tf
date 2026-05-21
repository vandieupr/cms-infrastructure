variable "project_name" {
  type = string
}

variable "environment" {
  type = string
}

variable "rds_instance_class" {
  type = string
}

variable "rds_db_name" {
  type = string
}

variable "rds_username" {
  type = string
}

variable "rds_password" {
  type      = string
  sensitive = true
}

variable "private_subnet_ids" {
  type = list(string)
}

variable "rds_sg_id" {
  type = string
}

variable "rds_engine_version" {
  type        = string
  default     = "16" # Để mặc định là "16" để AWS tự chọn bản patch mới nhất và ổn định nhất
  description = "The database engine version"
}