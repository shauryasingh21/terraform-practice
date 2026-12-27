terraform {
  required_version = ">=1.5.0"
  required_providers {
    aws={
    source = "hashicorp/aws"
    version= "~>6.0"
    }
  }
}
provider "aws" {
  region = "us-east-1"
}
resource "aws_instance" "demo" {
  ami = "ami-03bb220679d2049ac"
  instance_type = "t3.micro"
  tags = {
    Name= "demo_Instance"
  }
}