
// create a vpc
resource "aws_vpc" "vpc" {
  cidr_block       = var.vpc_cidr
  instance_tenancy = "default"

  tags = {
    Name = "${var.vpc_name}"
  }
}

// create public subnets 1
resource "aws_subnet" "public-subnet-1" {
  vpc_id     = aws_vpc.vpc.id
  cidr_block = var.public-subnet-1_cidr
  availability_zone = var.public-AZ

  tags = {
    Name = "${var.vpc_name}-public-subnet-1"
  }
}

// create public subnet 2
resource "aws_subnet" "public-subnet-2" {
  vpc_id     = aws_vpc.vpc.id
  cidr_block = var.public-subnet-2_cidr
  availability_zone = var.private-AZ

  tags = {
    Name = "${var.vpc_name}-public-subnet-2"
  }
}

// create private subnet 1
resource "aws_subnet" "private-subnet-1" {
  vpc_id     = aws_vpc.vpc.id
  cidr_block = var.private-subnet-1_cidr
  availability_zone = var.public-AZ

  tags = {
    Name = "${var.vpc_name}-private-subnet-1"
  }
}

// create private subnet 2
resource "aws_subnet" "private-subnet-2" {
  vpc_id     = aws_vpc.vpc.id
  cidr_block = var.private-subnet-2_cidr
  availability_zone = var.private-AZ     

  tags = {
    Name = "${var.vpc_name}-private-subnet-1"
  }
}


############################################

// create an internet gateway
resource "aws_internet_gateway" "gw" {
  vpc_id = aws_vpc.vpc.id

  tags = {
    Name = "${var.vpc_name}-igw"
  }
}

############################################

// create route table for public subnets
resource "aws_route_table" "public-rt" {
  vpc_id = aws_vpc.vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.gw.id
  }

  tags = {
    Name = "${var.vpc_name}-public-rt"
  }
}

// create route table for private subnets
resource "aws_route_table" "private-rt" {
  vpc_id = aws_vpc.vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.nat.id
  }

  tags = {
    Name = "${var.vpc_name}-private-rt"
  }
}
###########********************#############################

// public subnet 1 assoc
resource "aws_route_table_association" "public_assoc_1" {
  subnet_id = aws_subnet.public-subnet-1.id
  route_table_id = aws_route_table.public-rt.id
}

// public subnet 2 assoc
resource "aws_route_table_association" "public_assoc_2" {
  subnet_id = aws_subnet.public-subnet-2.id
  route_table_id = aws_route_table.public-rt.id
}

// private subnet 1 assoc
resource "aws_route_table_association" "private_assoc_1" {
  subnet_id = aws_subnet.private-subnet-1.id
  route_table_id = aws_route_table.private-rt.id
}

// private subnet 2 assoc
resource "aws_route_table_association" "private_assoc_2" {
  subnet_id = aws_subnet.private-subnet-2.id
  route_table_id = aws_route_table.private-rt.id
}


###################################################################

// create EIP for NAT
resource "aws_eip" "nat" {
  domain = "vpc"

  tags = {
    Name = "nat-eip"
  }
}

// create NAT gateway
resource "aws_nat_gateway" "nat" {
  allocation_id = aws_eip.nat.id
  subnet_id     = aws_subnet.public-subnet-1.id

  tags = {
    Name = "${var.vpc_name}-NAT"
  }

  # To ensure proper ordering, it is recommended to add an explicit dependency
  # on the Internet Gateway for the VPC.
  depends_on = [aws_internet_gateway.gw]
}