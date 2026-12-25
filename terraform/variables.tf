variable "region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t2.micro"

  validation {
    condition     = contains(["t2.micro", "t3.micro"], var.instance_type)
    error_message = "Instance type must be t2.micro or t3.micro (free tier)."
  }
}

variable "server_count" {
  description = "Number of EC2 instances"
  type        = number
  default     = 2

  validation {
    condition     = var.server_count >= 2 && var.server_count <= 4
    error_message = "Server count must be between 2 and 4."
  }
}

variable "my_ip" {
  description = "My public IP in CIDR form for SSH access"
  type        = string
}

variable "key_name" {
  description = "EC2 key pair name"
  type        = string
  default     = "techfest-key-007"
}

variable "project" {
  description = "Project tag prefix"
  type        = string
  default     = "techfest"
}
