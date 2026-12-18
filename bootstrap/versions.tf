terraform {
  required_version = ">= 1.10.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = var.region

  # Safety net: refuse to run against any account other than this one
  allowed_account_ids = [var.account_id]

  # Applied automatically to every resource that supports tags
  default_tags {
    tags = {
      Project     = var.project
      Environment = "bootstrap"
      ManagedBy   = "terraform"
      Owner       = var.owner
    }
  }
}