terraform {
  backend "s3" {
    bucket       = "seir-wk11-terraform-state-2026"
    key          = "wk11/run02/terraform.tfstate"
    region       = "eu-west-1"
    use_lockfile = true
    encrypt      = true
  }
}

# Configure the AWS Provider
provider "aws" {
  region = "us-east-1"
}

# Create a VPC
resource "aws_vpc" "example" {
  cidr_block = "10.0.0.0/16"
  tags = {
    "Name" = "tf-actions-vpc"
  }
}