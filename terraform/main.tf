provider "aws" {
  region = var.aws_region
}

module "vpc" {
  source = "./vpc"
}

module "sg" {
  source = "./sg"
  vpc_id = module.vpc.vpc_id
}


module "alb" {
  source         = "./alb"
  vpc_id         = module.vpc.vpc_id
  public_subnets = module.vpc.public_subnets
  alb_sg_id      = module.sg.alb_sg_id
  ssl_policy     = var.ssl_policy
  certificate_arn= var.certificate_arn
}

module "ecs" {
  source             = "./ecs"
  cluster_name       = var.cluster_name
  vpc_id             = module.vpc.vpc_id
  private_subnets    = module.vpc.private_subnets
  frontend_sg_id     = module.sg.frontend_sg_id
  backend_sg_id      = module.sg.backend_sg_id
  db_sg_id           = module.sg.db_sg_id
  backend_repo_url   = var.backend_repo_url
  frontend_repo_url  = var.frontend_repo_url
  tg_arn_backend     = module.alb.tg_arn_backend
  tg_arn_frontend    = module.alb.tg_arn_frontend
}
module "route53" {
  source             = "./route53"
  alb_dns_name       = module.alb.alb_dns_name
  alb_zone_id        = module.alb.alb_zone_id
  root_domain        = var.root_domain
}

module "database" {
  source             = "./db"
  vpc_id             = module.vpc.vpc_id
  private_subnets    = module.vpc.private_subnets
  db_sg_id           = module.sg.db_sg_id
  dbpass             = var.dbpass
}