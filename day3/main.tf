provider "aws" {
  region = "us-east-1"
}

module "ec2_instance" {
  source              = "./modules/ec2_instance"
  ami_value           = "ami-03bb220679d2049ac"
  instance_type_value = "t3.micro"
  subnet_value        = "subnet-051be5a88e76d62da"
}