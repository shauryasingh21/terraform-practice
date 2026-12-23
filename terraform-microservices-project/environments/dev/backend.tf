terraform {
  backend "s3" {
    bucket       = "company-terraform-state"
    key          = "microservices/dev/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}
