variable "aws_region" {
  description = "AWS region for the VPC"
  type        = string
  default     = "ap-south-1"
}

variable "project_name" {
  description = "Project prefix for resource naming"
  type        = string
  default     = "network-foundation"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "dev"
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.20.0.0/16"
}

variable "azs" {
  description = "Availability zones across at least two AZs"
  type        = list(string)
  default     = ["ap-south-1a", "ap-south-1b"]
}

variable "public_subnet_cidrs" {
  description = "CIDR blocks for public subnets"
  type        = list(string)
  default     = ["10.20.1.0/24", "10.20.2.0/24"]
}

variable "private_subnet_cidrs" {
  description = "CIDR blocks for private subnets"
  type        = list(string)
  default     = ["10.20.11.0/24", "10.20.12.0/24"]
}

variable "web_ingress_cidrs" {
  description = "Approved source CIDRs for web traffic; empty denies inbound traffic"
  type        = list(string)
  default     = []
  validation {
    condition     = alltrue([for cidr in var.web_ingress_cidrs : can(cidrnetmask(cidr)) && try(tonumber(split("/", cidr)[1]) > 0, false)])
    error_message = "Specify valid restricted IPv4 CIDRs; unrestricted ingress is forbidden."
  }
}

variable "enable_s3_endpoint" {
  description = "Enable an S3 gateway endpoint for private route tables"
  type        = bool
  default     = false
}

variable "flow_log_s3_arn" {
  description = "Optional approved S3 destination ARN for VPC flow logs"
  type        = string
  default     = null
}
