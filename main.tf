resource "aws_vpc" "task5vpc" {
  cidr_block       = "10.0.0.0/16"
  instance_tenancy = "default"

  tags = {
    Name = "task5-vpc"
  }
}

resource "aws_internet_gateway" "task5gw" {
  vpc_id = aws_vpc.task5vpc.id

  tags = {
    Name = "task5-vpc-ig"
  }
}

resource "aws_subnet" "task5-pub-sub" {
  vpc_id     = aws_vpc.task5vpc.id
  cidr_block = "10.0.1.0/24"

  tags = {
    Name = "task5-pub-sub"
  }
}


resource "aws_route_table" "task5-pub-rt" {
  vpc_id = aws_vpc.task5vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.task5gw.id
  }

    tags = {
    Name = "pub-route-table"
  }
}

#Route table association 

resource "aws_route_table_association" "pubsub-route-association" {
  subnet_id      = aws_subnet.task5-pub-sub.id
  route_table_id = aws_route_table.task5-pub-rt.id
}