provider "aws" {
  region = "us-east-1"
}

terraform {
  backend "s3" {
    bucket = "sctp-tfstate-ce13"
    key    = "jazlyn/act2.3.tfstate"
    region = "us-east-1"
  }
}