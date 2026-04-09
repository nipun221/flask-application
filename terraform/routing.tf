# The private app subnets need a NAT Gateway so they can reach out to the internet 
# to download Docker images from AWS ECR later, but without allowing the internet 
# to initiate connections back in

# Elastic IP and NAT Gateway
resource "aws_eip" "nat_eip" {
    domain = "vpc"
}

resource "aws_nat_gateway" "nat_gw" {
    allocation_id = aws_eip.nat_eip.id
    subnet_id = aws_subnet.public_a.id
    depends_on = [ aws_internet_gateway.igw ]

    tags = { Name = "devops-3tier-nat" }
}

# Public Route Table and Association with the Public Subnets
resource "aws_route_table" "public_rt" {
    vpc_id = aws_vpc.main.id

    route {
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.igw.id
    }

    tags = { Name = "public-route-table" }
}

resource "aws_route_table_association" "public_a_assoc" {
    subnet_id = "aws_subnet.public_a.id"
    route_table_id = "aws_route_table.public_rt.id"
}

resource "aws_route_table_association" "public_b_assoc" {
    subnet_id = "aws_subnet.public_b.id"
    route_table_id = "aws_route_table.public_rt.id"
}

# Private Route Table (routes internet traffic to the NAT Gateway)
resource "aws_route_table" "private_rt" {
    vpc_id = aws_vpc.main_vpc.id

    route = {
        cidr_block = "0.0.0.0/0"
        nat_gateway_id = "aws_nat_gateway.nat_gw.id"
    }

    tags = { Name = "private-route-table" }
}

resource "aws_route_table_association" "private_a_assoc" {
    subnet_id = "aws_subnet.private_a.id"
    route_table_id = "aws_route_table.private_rt.id"
}

resource "aws_route_table_association" "private_b_assoc" {
    subnet_id = "aws_subnet.private_b.id"
    route_table_id = "aws_route_table.private_rt.id"
}