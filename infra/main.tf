terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "ap-southeast-2"
}

# Automatically fetch the latest Amazon Linux 2 AMI in ap-southeast-2
data "aws_ami" "amazon_linux_2" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }
}

# Security Group allowing SSH (port 22) and HTTP (port 80)
resource "aws_security_group" "nookwell_sg" {
  name        = "nookwell-web-sg"
  description = "Allow SSH and HTTP traffic for Nookwell web server"

  ingress {
    description = "SSH access"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "HTTP web traffic"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "Allow all outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# EC2 Instance
resource "aws_instance" "nookwell_server" {
  ami                    = data.aws_ami.amazon_linux_2.id
  instance_type          = "t3.micro"
  key_name               = "my-keys"
  vpc_security_group_ids = [aws_security_group.nookwell_sg.id]

  tags = {
    Name = "Nookwell-Server"
  }
}

# Output the Public IP for Ansible and browser testing
output "ec2_public_ip" {
  description = "Public IP address of the Nookwell EC2 server"
  value       = aws_instance.nookwell_server.public_ip
}
