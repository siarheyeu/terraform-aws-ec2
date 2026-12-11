provider "aws" {
  region = "us-east-1"
}

module "network" {
  source            = "../../modules/network"
  project_name      = var.project_name
  vpc_cidr          = var.vpc_cidr
  subnet_cidr       = var.subnet_cidr
  availability_zone = var.availability_zone
}

module "ec2" {
  source        = "../../modules/ec2"
  project_name  = var.project_name
  vpc_id        = module.network.vpc_id
  subnet_id     = module.network.subnet_id
  ami_id        = var.ami_id
  instance_type = var.instance_type
  key_name      = var.key_name
}
