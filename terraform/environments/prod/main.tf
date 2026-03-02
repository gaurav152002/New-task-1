###########################################
# PROD ENVIRONMENT
# gaurav-task-new1 - Production Setup
###########################################

provider "aws" {
  region = var.region
}

# Fetch Latest Ubuntu AMI
data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }
}

# VPC Module
module "gaurav-task-new1-vpc" {
  source             = "../../modules/vpc"
  env                = "prod"
  vpc_cidr           = var.vpc_cidr
  public_subnet_cidr = var.public_subnet_cidr
  az                 = var.az
}

# EC2 Module
module "gaurav-task-new1-ec2" {
  source        = "../../modules/ec2"
  env           = "prod"
  vpc_id        = module.gaurav-task-new1-vpc.vpc_id
  subnet_id     = module.gaurav-task-new1-vpc.public_subnet_id
  ami_id        = data.aws_ami.ubuntu.id
  instance_type = var.instance_type
  key_name      = var.key_name
}