variable "aws_region" {
  description = "AWS Region"
  type        = string
  default     = "ap-south-1"
}

variable "vpc_cidr" {
  description = "CIDR block for VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  description = "CIDR block for the Public Subnet"
  type        = string
  default     = "10.0.1.0/24"
}

variable "private_subnet_cidr" {
  description = "CIDR block for the Private Subnet"
  type        = string
  default     = "10.0.2.0/24"
}

variable "availability_zone" {
  description = "AZ for subnets"
  type        = string
  default     = "ap-south-1a"
}

variable "ami_id" {
  description = "AMI ID"
  type        = string
  default     = "ami-0cd977c8141478382"
}

variable "jenkins_instance_type" {
  description = "Jenkins Server"
  type        = string
  default     = "c7i-flex.large"
}

variable "app_instance_type" {
  description = "Instance type for Application & Monitoring Servers"
  type        = string
  default     = "c7i-flex.large"
}

variable "public_key_path" {
  description = "Path to the SSH public key on the Control Node"
  type        = string
  default     = "~/.ssh/lms-key.pub"
}
