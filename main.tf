# Availability Zones Data Source
data "aws_availability_zones" "available" {
  state = "available"
}

# AMI Data Source
data "aws_ami" "ubuntu" {
    most_recent = true
    owners = [ "amazon" ]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-focal-20.04-amd64-server-*"]
  }
}

# VPC Creation
resource "aws_vpc" "my_vpc" {
  cidr_block = var.vpc_cidr

  tags = {
    Name = "Terraform-VPC"
  }
}

# Subnet Creation (Public subnet)
resource "aws_subnet" "my_public_subnet" {
  count                   = length(var.public_subnet_cidr)
  vpc_id                  = aws_vpc.my_vpc.id
  cidr_block              = var.public_subnet_cidr[count.index]
  availability_zone       = data.aws_availability_zones.available.names[count.index]
  map_public_ip_on_launch = true
  tags = {
    Name = "Terraform-Subnet-${count.index + 1}"
  }
}

# Subnet Creation (Private Subnet)
resource "aws_subnet" "my_private_subnet" {
  count                   = length(var.private_subnet_cidr)
  vpc_id                  = aws_vpc.my_vpc.id
  cidr_block              = var.private_subnet_cidr[count.index]
  availability_zone       = data.aws_availability_zones.available.names[count.index]

  tags = {
    Name = "Terraform-Private-Subnet-${count.index + 1}"
  }
}

# Internate Gateway Creation
resource "aws_internet_gateway" "my_igw" {
    vpc_id = aws_vpc.my_vpc.id
    
    tags = {
        Name = "Terraform-IGW"
    }
  
}


# Route Table Creation
resource "aws_route_table" "my_public_table" {
    vpc_id = aws_vpc.my_vpc.id
    
    route {
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.my_igw.id
    }   
}

resource "aws_route_table" "my_private_table" {
    vpc_id = aws_vpc.my_vpc.id
  
}

# Route Table Association
resource "aws_route_table_association" "public_association" {
    count          = length(var.public_subnet_cidr)
    subnet_id      = aws_subnet.my_public_subnet[count.index].id
    route_table_id = aws_route_table.my_public_table.id
}

resource "aws_route_table_association" "private_association" {
    count          = length(var.private_subnet_cidr)
    subnet_id      = aws_subnet.my_private_subnet[count.index].id
    route_table_id = aws_route_table.my_private_table.id
}


# security group creation
resource "aws_security_group" "my_sg" {
    name        = "Terraform-SG"
    description = "Security group for Terraform EC2 instance"
    vpc_id      = aws_vpc.my_vpc.id
    
    ingress {
        from_port   = 22
        to_port     = 22
        protocol    = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
        from_port   = 80
        to_port     = 80
        protocol    = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }

    egress {
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }
}


# key pair creation
resource "aws_key_pair" "my_key" {
    key_name   = "task24-key"
    public_key = file(var.key_pair )
}

# EC2 Instance Creation
resource "aws_instance" "my_instance" {
  count         = 2
  ami           = data.aws_ami.ubuntu.id
  instance_type = var.instance_type
  subnet_id = aws_subnet.my_public_subnet[count.index].id
  vpc_security_group_ids = [aws_security_group.my_sg.id]
  key_name      = aws_key_pair.my_key.key_name
   

  tags = {
    Name = "${var.instance_name}-${count.index + 1}"
  }
  
  root_block_device {
    volume_size = 10
    volume_type = "gp3"
  }
}
