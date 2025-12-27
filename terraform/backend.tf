terraform {
  backend "s3" {
    bucket         = "three-tier-ecs"
    key            = "terraform.tfstate"
    region         = "ap-south-1"
    encrypt        = true
    dynamodb_table = "my-tf-lock-table"
  }
}