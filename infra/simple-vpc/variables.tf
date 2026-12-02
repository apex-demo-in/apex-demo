variable "region" {
  description = "AWS region to deploy the VPC into."
  type        = string
  default     = "us-east-2"
}

variable "name" {
  description = "Name prefix applied to the VPC and its resources."
  type        = string
  default     = "simple-vpc"
}

variable "vpc_cidr" {
  description = "IPv4 CIDR block for the VPC."
  type        = string
  default     = "10.20.0.0/16"
}

variable "subnet_cidrs" {
  description = "IPv4 CIDR blocks for the private subnets. Each one is placed in a separate availability zone and must sit inside vpc_cidr."
  type        = list(string)
  default     = ["10.20.1.0/24", "10.20.2.0/24"]

  validation {
    condition     = length(var.subnet_cidrs) > 0
    error_message = "subnet_cidrs must contain at least one CIDR block."
  }
}

variable "owner" {
  description = "Owner tag applied to every resource."
  type        = string
  default     = "platform-team"
}

variable "environment" {
  description = "Environment tag applied to every resource."
  type        = string
  default     = "dev"
}

variable "log_retention_days" {
  description = "Retention in days for the VPC flow log CloudWatch log group (minimum 365)."
  type        = number
  default     = 365

  validation {
    condition     = var.log_retention_days >= 365
    error_message = "log_retention_days must be at least 365."
  }
}

variable "kms_key_deletion_window_days" {
  description = "Waiting period, in days, before the KMS key is deleted."
  type        = number
  default     = 30

  validation {
    condition     = var.kms_key_deletion_window_days >= 7 && var.kms_key_deletion_window_days <= 30
    error_message = "kms_key_deletion_window_days must be between 7 and 30."
  }
}
