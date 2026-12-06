
resource "aws_instance" "smartpos" {
  ami                         = "ami-04fcb263575fa04fb"
  instance_type               = "t3.micro"
  subnet_id                   = "subnet-0a10e5bec9cb619aa"
  vpc_security_group_ids      = ["sg-01a91203abf792122"]
  key_name                    = "pos"
  associate_public_ip_address = true

  root_block_device {
    volume_size           = 20
    volume_type           = "gp3"
    encrypted             = false
    delete_on_termination = true
  }

  metadata_options {
    http_endpoint               = "enabled"
    http_tokens                 = "required"
    http_put_response_hop_limit = 2
  }

  tags = {
    Name = "pos-system"
  }

  lifecycle {
    prevent_destroy = true
  }
}

# Security group for Nagios monitoring server
resource "aws_security_group" "nagios_sg" {
  name        = "smartpos-nagios-sg"
  description = "Security group for Nagios monitoring server"
  vpc_id      = "vpc-099025b3daca4f9d2"

  ingress {
    description = "SSH access from my IP"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["49.156.80.24/32"]
  }

  ingress {
    description = "Nagios web dashboard from my IP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["49.156.80.24/32"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "smartpos-nagios-sg"
  }
}

# Separate Nagios monitoring server
resource "aws_instance" "nagios" {
  ami                         = "ami-04fcb263575fa04fb"
  instance_type               = "t3.micro"
  subnet_id                   = "subnet-02cc00f0b29d75acf"
  vpc_security_group_ids      = [aws_security_group.nagios_sg.id]
  key_name                    = "pos"
  associate_public_ip_address = true

  root_block_device {
    volume_size           = 20
    volume_type           = "gp3"
    encrypted             = false
    delete_on_termination = true
  }

  metadata_options {
    http_endpoint               = "enabled"
    http_tokens                 = "required"
    http_put_response_hop_limit = 2
  }

  tags = {
    Name = "smartpos-nagios"
  }

  lifecycle {
    prevent_destroy = true
  }
}

resource "aws_vpc_security_group_ingress_rule" "smartpos_nrpe" {
  security_group_id = "sg-01a91203abf792122"

  description = "Allow NRPE monitoring from Nagios server"
  ip_protocol = "tcp"
  from_port   = 5666
  to_port     = 5666
  cidr_ipv4   = "172.31.14.206/32"
}
