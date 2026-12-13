resource "aws_vpc" "my_vpc" {
  cidr_block = var.vpc_cidr
  tags = {
    Name = "Terraform_VPC"
  }
}

# resource "aws_subnet" "my_subnet" {
#   count      = length(var.subnet_cidr)
#   vpc_id     = aws_vpc.my_vpc.id
#   cidr_block = var.subnet_cidr[count.index]
#   tags = {
#     Name = "Terraform_Subnet_${count.index + 1}"
#   }
# }

resource "aws_subnet" "my_subnet" {
  count = 3
  vpc_id     = aws_vpc.my_vpc.id
  cidr_block = cidrsubnet(var.vpc_cidr, 8, count.index)
  tags = {
    Name = "Terraform_Subnet_${count.index + 1}"
  }
}