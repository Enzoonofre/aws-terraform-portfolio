terraform {
  backend "s3" {
    # "bucket" is passed at init time via backend.hcl (kept out of Git)
    key          = "envs/dev/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true # native S3 state locking (Terraform >= 1.10)
  }
}