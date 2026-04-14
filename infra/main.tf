terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {
    bucket = "velq-demo-terraform-state"
    key    = "service-one/terraform.tfstate"
    region = "us-east-1"
  }
}

provider "aws" {
  region = var.aws_region
}

# --------------------------------------------------------------------------
# VPC — sourced from shared platform module
# --------------------------------------------------------------------------
module "vpc" {
  source = "github.com/Velq-dev/velq-demo-terraform-modules//modules/vpc"

  name        = "service-one"
  environment = var.environment

  cidr_block           = "10.1.0.0/16"
  public_subnet_cidrs  = ["10.1.1.0/24", "10.1.2.0/24"]
  private_subnet_cidrs = ["10.1.10.0/24", "10.1.11.0/24"]
  availability_zones   = ["us-east-1a", "us-east-1b"]
}

# --------------------------------------------------------------------------
# ECS Service — sourced from shared platform module
# --------------------------------------------------------------------------
module "ecs_service" {
  source = "github.com/Velq-dev/velq-demo-terraform-modules//modules/ecs_service"

  service_name    = "service-one"
  environment     = var.environment
  aws_region      = var.aws_region
  vpc_id          = module.vpc.vpc_id
  subnet_ids      = module.vpc.private_subnet_ids
  container_image = var.container_image
  container_port  = 8080
  desired_count   = var.desired_count

  environment_variables = [
    { name = "NODE_ENV",     value = var.environment },
    { name = "APP_VERSION",  value = var.app_version },
  ]
}
