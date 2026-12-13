# terraform {
#   required_providers {
#     aws = {
#       source  = "hashicorp/aws"
#       version = "~> 4.16"
#     }
#   }
#   required_version = ">= 1.3.0"
# }

# provider "aws" {
#   region = "us-east-1"
# }

resource "aws_instance" "my_ec2_instance" {
  for_each = var.map_of_objects
  ami           = each.value.ami
  instance_type = each.value.type

  tags = {
    Name = each.value.name
  }
}

output "ec2_instance_ids" {
  value = { for k, v in aws_instance.my_ec2_instance : k => v.id }
}