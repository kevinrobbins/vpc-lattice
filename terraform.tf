terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.92"
    }
  }

  backend "s3" {
    bucket = "terraform-state-295146665962-us-east-2-an"
    key    = "vpc-lattice/terraform.tfstate"
    region = "us-east-2"
  }

  required_version = ">= 1.2"
}

provider "aws" {
  region = var.aws_region
}
