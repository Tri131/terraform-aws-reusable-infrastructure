terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region  = var.aws_region
  profile = "terraform-project"
}

module "vpc" {
  source = "../../modules/vpc"

  client_name         = var.client_name
  environment         = var.environment
  vpc_cidr            = var.vpc_cidr
  public_subnet_cidr  = var.public_subnet_cidr
  private_subnet_cidr = var.private_subnet_cidr
  availability_zone   = var.availability_zone

  common_tags = {
    Project     = "Reusable-AWS-Infrastructure"
    Environment = var.environment
    Client      = var.client_name
    ManagedBy   = "Terraform"
  }
}