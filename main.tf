terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

# Chama o módulo da VPC
module "vpc" {
  source              = "./modules/vpc"
  vpc_cidr_block      = "10.0.0.0/16"
  public_subnet_cidrs = ["10.0.1.0/24", "10.0.2.0/24"]
}

# Chama o módulo do Security Group
module "security_group" {
  source = "./modules/security-group"
  vpc_id = module.vpc.vpc_id
}

# Chama o módulo da EC2
module "ec2" {
  source = "./modules/ec2"
  security_group_id = module.security_group.security_group_id
  public_subnet_id  = module.vpc.public_subnet_ids[0]
}

# Chama o módulo do S3 Bucket
module "s3_bucket" {
  source = "./modules/s3-bucket"
  bucket_name = "iac-fiap-work-devops-01" # Nome de exibição do bucket
}

# Chama o módulo do ECS Cluster
module "ecs_cluster" {
  source = "./modules/ecs-cluster"
}

# Chama o módulo do Secrets Manager
module "secrets_manager" {
  source = "./modules/secrets-manager"
  secret_name = "fiap-minha-nova-chave-secreta"
  secret_value = "valor-secreto-para-fiap-iac"
}