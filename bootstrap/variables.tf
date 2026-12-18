variable "region" {
  description = "AWS region for the state bucket"
  type        = string
  default     = "us-east-1"
}

variable "account_id" {
  description = "AWS account ID allowed to run this configuration"
  type        = string

  validation {
    condition     = can(regex("^[0-9]{12}$", var.account_id))
    error_message = "account_id must be a 12-digit AWS account ID."
  }
}

variable "project" {
  description = "Project name, used in resource names and tags"
  type        = string
  default     = "aws-terraform-portfolio"
}

variable "owner" {
  description = "Owner tag value"
  type        = string
  default     = "enzo"
}