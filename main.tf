provider "aws" {
  region = "us-east-1"  # Change to your preferred region
}

# VPC
resource "aws_vpc" "project5_vpc" {
  cidr_block = "10.0.0.0/16"
  tags = {
    Name = "project5_vpc"
  }
}

# Subnet
resource "aws_subnet" "project5_subnet" {
  vpc_id     = aws_vpc.project5_vpc.id
  cidr_block = "10.0.1.0/24"
}

# Security Group
resource "aws_security_group" "project5_sg" {
  name        = "project5_sg"
  description = "Allow SSH and monitoring"
  vpc_id      = aws_vpc.project5_vpc.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]  # SSH from anywhere (for testing)
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# EC2 Instance
resource "aws_instance" "project5_ec2" {
  ami           = "ami-0c02fb55956c7d316"  # Ubuntu 22.04
  instance_type = "t3.micro"
  subnet_id     = aws_subnet.project5_subnet.id
  vpc_security_group_ids = [aws_security_group.project5_sg.id]
  tags = {
    Name = "Project5-EC2"
  }
}
