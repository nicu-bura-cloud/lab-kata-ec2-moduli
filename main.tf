terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "eu-central-1"
}


output "id_della_mia_vpc_nicu" {
  value = module.rete_kata4.vpc_id
}
module "rete_kata4" {
  source = "../moduli/vpc"
  vpc_cidr       = "10.0.0.0/16"
  project_name = "kata4-nicu"
}
module "sg_ssh" {
  source           = "./moduli/sg"
  vpc_id           = module.rete_kata4.vpc_id  # TOLTE LE " "
  sub_nicu_sg_kata = "nicu-sg-lab"
}

module "ec2_test" {
  source    = "./moduli/ec2"
  ami       = "ami-0faab6bdbac9486fb"
  subnet_id = module.rete_kata4.public_subnet_id  # TOLTE LE " "
  sg_ids    = [module.sg_ssh.sg_id]
  key_name  = "moduli-key-kata"  # SENZA .pem
  tags      = { Name = "ec2-nicu-kata" }
}

