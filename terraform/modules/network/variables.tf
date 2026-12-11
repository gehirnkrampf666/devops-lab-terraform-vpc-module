variable "name" {
  description = "Name of the environment, used in resource names and tags (e.g. dev, staging, qa)."
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9-]{2,20}$", var.name))
    error_message = "name must be 2 to 20 characters long and contain only lowercase letters, digits and \"-\"."
  }
}

variable "cidr" {
  description = "IPv4 CIDR block of the VPC, prefix length /16 to /20 (e.g. 10.10.0.0/16)."
  type        = string

  validation {
    condition     = can(cidrhost(var.cidr, 0))
    error_message = "cidr must be a valid CIDR block, e.g. 10.10.0.0/16."
  }

  validation {
    condition     = try(tonumber(split("/", var.cidr)[1]) >= 16 && tonumber(split("/", var.cidr)[1]) <= 20, false)
    error_message = "cidr must have a prefix length between /16 and /20."
  }
}

variable "az_count" {
  description = "Number of availability zones to spread the subnets over (1 to 3)."
  type        = number
  default     = 2

  validation {
    condition     = var.az_count >= 1 && var.az_count <= 3 && floor(var.az_count) == var.az_count
    error_message = "az_count must be a whole number from 1 to 3."
  }
}

variable "enable_nat" {
  description = "Create a NAT Gateway so the private subnets can reach the internet. Costs money every hour."
  type        = bool
  default     = false
}