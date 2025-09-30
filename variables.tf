variable "aws_region" {
  description = "AWS Region"
  type = string
}
variable "name" {
  description = "name"
  type = string
}

variable "vpc_cidr" {
  description = "Vpc cidr"
  type = string
}

variable "azs" {
  description = "availability zones"
  type = list(string)
}
variable "public_subnets" {
  description = "public subnets"
  type = list(string)
}
variable "private_subnets" {
  description = "private subnets"
  type = list(string)
}
variable "intra_subnets" {
  description = "intra subnets"
  type = list(string)
}
variable "env" {
  description = "Enviornment"
  type = string
}

