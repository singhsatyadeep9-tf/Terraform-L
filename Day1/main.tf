provider "aws" {
    region = "ap-south-1"
  
}
variable "instance_name" {
    description = "Name of EC2 Instance"
    type = string
    default = "My-Terraform_Instance"
}

resource "aws_instance" "example" {
  ami                     = "ami-05d2d839d4f73aafb"
  instance_type           = "t3.micro"
  key_name = "cloud2-key"

  tags = {
    Name = var.instance_name
  }
}
