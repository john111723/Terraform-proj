provider "aws" {
  region = var.aws_region
}

resource "aws_vpc" "ter-test-vpc" {
  cidr_block = var.vpc_cidr_block
}

resource "aws_subnet" "ter-test-subnet" {
  vpc_id     = aws_vpc.ter-test-vpc.id
  cidr_block = var.subnet_cidr_block
}

resource "aws_internet_gateway" "ter-test-igw" {
  vpc_id = aws_vpc.ter-test-vpc.id
}

resource "aws_route_table" "ter-test-rt" {
  vpc_id = aws_vpc.ter-test-vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.ter-test-igw.id
  }
}

resource "aws_route_table_association" "ter-test-rta" {
  subnet_id      = aws_subnet.ter-test-subnet.id
  route_table_id = aws_route_table.ter-test-rt.id
}

resource "aws_security_group" "ter-test-sg" { 
  name        = "allow_ssh_http"
  description = "Allow SSH and HTTP"
  vpc_id      = aws_vpc.ter-test-vpc.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.ssh_allowed_ip]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "ter-test-instance" {
  ami           = "ami-098341ffb8b768450" # Ensure this AMI is valid for ap-southeast-2
  instance_type = var.instance_type
  subnet_id = aws_subnet.ter-test-subnet.id

  associate_public_ip_address = true
  vpc_security_group_ids = [aws_security_group.ter-test-sg.id]  
  key_name = "First-Demo-Keypair" # Ensure this key pair exists in your AWS account)
    tags = {
        Name ="My-Custom-VPC-Server"
    }   

}