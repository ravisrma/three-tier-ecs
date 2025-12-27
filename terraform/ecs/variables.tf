variable "cluster_name" {}
variable "vpc_id" {}
variable "private_subnets" { type = list(string) }
variable "backend_repo_url" {}
variable "frontend_repo_url" {}
variable "tg_arn_backend" {}
variable "tg_arn_frontend" {}
variable "frontend_sg_id" { type = string }
variable "backend_sg_id"  { type = string }
variable "db_sg_id"       { type = string }