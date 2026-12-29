resource "aws_vpc" "client-vpc" {
  cidr_block       = "10.0.0.0/24"
  instance_tenancy = "default"

  tags = {
    Name = "client-vpc"
  }
}

resource "aws_subnet" "client-subnet" {
  vpc_id     = aws_vpc.client-vpc.id
  cidr_block = "10.0.0.0/24"

  tags = {
    Name = "client-subnet"
  }
}