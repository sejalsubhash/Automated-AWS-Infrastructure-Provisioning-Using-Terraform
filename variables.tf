variable "region" {
    description = "The region where resources will be created."
    type        = string
}

variable "vpc_cidr" {
    description = "CIDR block for the VPC."
    type        = string
  
}

variable "public_subnet_cidr" {
    description = "CIDR block for the public subnet."
    type        = list(string)
  
}

variable "private_subnet_cidr" {
    description = "CIDR block for the private subnet."
    type        = list(string)
  
}

variable "key_pair" {
    description = "The name of the key pair to use for EC2 instance."
    type        = string
  
}

variable "instance_type" {
    description = "The type of EC2 instance to use."
    type        = string
  
}

variable "instance_name" {
    description = "The name of the EC2 instance."
    type        = string
  
}