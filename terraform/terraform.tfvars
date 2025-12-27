aws_region        = "ap-south-1"   # Your AWS region
root_domain       = "codewithravi.website"   # Your Route53 hosted zone (change to your domain)
cluster_name      = "three-tier"

backend_repo_url  = "522814736852.dkr.ecr.ap-south-1.amazonaws.com/backend:latest"
frontend_repo_url = "522814736852.dkr.ecr.ap-south-1.amazonaws.com/frontend:latest"
dbpass            = "admin@123"

# ALB SSL/TLS
ssl_policy        = "ELBSecurityPolicy-2016-08"
certificate_arn   = "arn:aws:acm:ap-south-1:522814736852:certificate/379b83a0-32df-41b2-b4c3-03de1b06bb0a"

