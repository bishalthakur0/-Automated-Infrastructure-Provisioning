provider "aws" {
  region = var.aws_region
}

module "vpc" {
  source            = "./modules/vpc"
  project_name      = var.project_name
  vpc_cidr_block    = var.vpc_cidr_block
  public_subnet_cidrs = var.public_subnet_cidrs
}

module "ec2" {
  source        = "./modules/ec2"
  project_name  = var.project_name
  vpc_id        = module.vpc.vpc_id
  subnet_id     = module.vpc.public_subnet_ids[0]
  ami_id        = var.ami_id
  instance_type = var.instance_type
  key_name      = var.key_name
}

module "s3" {
  source      = "./modules/s3"
  bucket_name = var.s3_bucket_name
  environment = var.environment
}