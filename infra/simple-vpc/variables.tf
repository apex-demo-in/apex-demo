variable "region" {
  description = "AWS region to deploy the VPC into."
  type        = string
  default     = "us-west-2"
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
