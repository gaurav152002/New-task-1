##############################################
# VPC MODULE
# Creates:
# - VPC
# - Internet Gateway
# - Public Subnet
# - Route Table
##############################################

resource "aws_vpc" "gaurav-task-new1-vpc" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "gaurav-task-new1-${var.env}-vpc"
  }
}

# Internet Gateway for Public Internet Access
resource "aws_internet_gateway" "gaurav-task-new1-igw" {
  vpc_id = aws_vpc.gaurav-task-new1-vpc.id

  tags = {
    Name = "gaurav-task-new1-${var.env}-igw"
  }
}

# Public Subnet
resource "aws_subnet" "gaurav-task-new1-public-subnet" {
  vpc_id                  = aws_vpc.gaurav-task-new1-vpc.id
  cidr_block              = var.public_subnet_cidr
  map_public_ip_on_launch = true
  availability_zone       = var.az

  tags = {
    Name = "gaurav-task-new1-${var.env}-public-subnet"
  }
}

# Public Route Table
resource "aws_route_table" "gaurav-task-new1-public-rt" {
  vpc_id = aws_vpc.gaurav-task-new1-vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.gaurav-task-new1-igw.id
  }

  tags = {
    Name = "gaurav-task-new1-${var.env}-public-rt"
  }
}

# Associate Route Table with Subnet
resource "aws_route_table_association" "gaurav-task-new1-public-assoc" {
  subnet_id      = aws_subnet.gaurav-task-new1-public-subnet.id
  route_table_id = aws_route_table.gaurav-task-new1-public-rt.id
}