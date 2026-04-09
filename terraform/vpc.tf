# This creates the VPC, Internet Gateway (IGW), and the Subnets

resource "aws_vpc" "main_vpc" {
    cidr_block = "10.0.0.0/16"
    enable_dns_support = true
    enable_dns_hostnames = true

    tags = {
        Name = "devops-3tier-vpc"
    }
}

resource "aws_internet_gateway" "igw" {
    vpc_id = aws_vpc.main_vpc.id

    tags = {
        Name = "devops-3tier-igw"
    }
}

# Public Subnets (across 2 AZs)
resource "aws_subnet" "public_a" {
    vpc_id = aws_vpc.main_vpc.id
    cidr_block = "10.0.1.0/24"
    availability_zone = "ap-south-1a"
    map_public_ip_on_launch = true

    tags = {
        Name = "public-subnet-a"
    }
}

resource "aws_subnet" "public_b" {
    vpc_id = aws_vpc.main_vpc.id
    cidr_block = "10.0.2.0/24"
    availability_zone = "ap-south-1b"
    map_public_ip_on_launch = true

    tags = {
        Name = "public-subnet-b"
    }
}

# Private App Subnets (for Docker container)
resource "aws_subnet" "private_a" {
    vpc_id = aws_vpc.main_vpc.id
    cidr_block = "10.0.3.0/24"
    availability_zone = "ap-south-1a"
    
    tags = {
        Name = "private-subnet-a"
    }
}

resource "aws_subnet" "private_app_b" {
  vpc_id            = aws_vpc.main_vpc.id
  cidr_block        = "10.0.4.0/24"
  availability_zone = "ap-south-1b"

  tags = { Name = "private-app-subnet-b" }
}

# Private DB Subnets (for RDS)
resource "aws_subnet" "private_db_a" {
  vpc_id            = aws_vpc.main_vpc.id
  cidr_block        = "10.0.5.0/24"
  availability_zone = "ap-south-1a"

  tags = { Name = "private-db-subnet-a" }
}

resource "aws_subnet" "private_db_b" {
  vpc_id            = aws_vpc.main_vpc.id
  cidr_block        = "10.0.6.0/24"
  availability_zone = "ap-south-1b"

  tags = { Name = "private-db-subnet-b" }
}