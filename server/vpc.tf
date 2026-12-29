resource "aws_vpc" "server-vpc" {
  cidr_block       = "10.0.1.0/24"
  instance_tenancy = "default"

  tags = {
    Name = "server-vpc"
  }
}

resource "aws_subnet" "server-subnet" {
  vpc_id     = aws_vpc.server-vpc.id
  cidr_block = "10.0.1.0/24"

  tags = {
    Name = "server-subnet"
  }
}