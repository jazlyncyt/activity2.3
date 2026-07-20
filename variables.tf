variable "name" {
   type = string
   description = "name of app"
}

variable "key_name" {
   type = string
   description = "name of key pair"
   default = "jazlyn-key-pair"
}

variable "instance_type" {
   type = string
   description = "EC2 instance type"
   default = "t3.micro"
}

 
