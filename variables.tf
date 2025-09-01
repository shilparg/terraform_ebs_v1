variable "name" {
   type = string
   description = "name of app"
   default = "shilpa"
}

variable "aws_region" {
  default = "us-east-1"
}

variable "availability_zone" {
  type    = string
  default = "us-east-1a"
}
