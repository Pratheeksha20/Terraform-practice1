variable "aws_region" {
  description = "AWS region for the lab"
  type        = string
  default     = "us-west-1"
}

variable "project_name" {
  description = "Prefix for resource names"
  type        = string
  default     = "Prathee"
}

variable "vpc_cidr" {
  type    = string
  default = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  type    = string
  default = "10.0.1.0/24"
}

variable "private_subnet_cidr" {
  type    = string
  default = "10.0.2.0/24"
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
}

variable "key_pair_name" {
  description = "Name of an existing EC2 key pair in us-west-1 (created separately in AWS)"
  type        = string
  default     = "terraform20-key"
}
