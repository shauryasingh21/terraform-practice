provider "aws" {
  region = "us-east-1"
}
resource "aws_instance" "myinstance" {
  ami = "ami-03bb220679d2049ac"
  instance_type = "t3.micro"
  tags = {
    name = "myinstance"
  }
}

resource "aws_s3_bucket" "mybucket" {
  bucket = "shaurya-demo-bucket2026"
}
resource "aws_dynamodb_table" "terraform_lock" {
  name = "terraform-lock"
  billing_mode = "PAY_PER_REQUEST"
  hash_key = "LockID"
  attribute {
    name = "LockID"
    type = "S"
  }
}