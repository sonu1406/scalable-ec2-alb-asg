variable "region" { type = string, default = "us-east-1" }
variable "project" { type = string, default = "scalable-webapp" }

variable "instance_type" { type = string, default = "t3.micro" }
variable "min_size" { type = number, default = 2 }
variable "desired_size" { type = number, default = 2 }
variable "max_size" { type = number, default = 6 }

variable "ami_id" { type = string, default = "" }
