data "aws_vpc" "selected" {
 filter {
   name   = "tag:Name"
   values = ["ce13-vpc"] # to be replaced with your VPC name
 }
}

data "aws_ami" "this" {
    most_recent = true
    owners = ["amazon"]
    filter {
        name = "architecture"
        values = ["x86_64"] 
    }
    filter {
        name = "name"
        values = ["al2023-ami-2023.12.20260710.0-kernel-6.18-x86_64"]
    }
}

data "aws_subnet" "public" {
    filter {
        name = "tag:Name"
        values = ["ce13-subnet-public1-us-east-1a"]
    }
}
