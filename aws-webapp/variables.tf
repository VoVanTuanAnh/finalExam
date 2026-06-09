variable "aws_region" {
  default = "ap-southeast-1"
}

variable "db_username" {
  default = "admin"
}

variable "db_password" {
  sensitive = true
}