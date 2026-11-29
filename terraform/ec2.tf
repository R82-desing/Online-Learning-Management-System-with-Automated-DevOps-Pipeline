resource "aws_key_pair" "lms_key" {
  key_name   = "lms-project-key"
  public_key = file(var.public_key_path)
}

# Security Group for Public Jenkins Server
resource "aws_security_group" "public_sg" {
  name        = "lms-jenkins-public-sg"
  description = "Allow SSH, HTTP, and Jenkins UI access"
  vpc_id      = aws_vpc.lms_vpc.id

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "HTTP Nginx Reverse Proxy"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Jenkins Web UI"
    from_port   = 8080
    to_port     = 8080
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "lms-public-sg"
  }
}

# Security Group for Private App & Monitoring Servers
resource "aws_security_group" "private_sg" {
  name        = "lms-private-sg"
  description = "Allow internal VPC traffic between Jenkins, App, and Monitoring nodes"
  vpc_id      = aws_vpc.lms_vpc.id

  ingress {
    description = "Internal SSH from VPC"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.vpc_cidr]
  }

  ingress {
    description = "HTTP App Traffic from VPC"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = [var.vpc_cidr]
  }

  ingress {
    description = "App & Monitoring Ports"
    from_port   = 3000
    to_port     = 9100
    protocol    = "tcp"
    cidr_blocks = [var.vpc_cidr]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "lms-private-sg"
  }
}

# 1. Jenkins Server (Public Subnet)
resource "aws_instance" "jenkins_server" {
  ami                    = var.ami_id
  instance_type          = var.jenkins_instance_type
  subnet_id              = aws_subnet.public_subnet.id
  vpc_security_group_ids = [aws_security_group.public_sg.id]
  key_name               = aws_key_pair.lms_key.key_name

  tags = {
    Name = "Jenkins-Server"
    Role = "jenkins"
  }
}

# 2. Application Servers (2 Instances in Private Subnet)
resource "aws_instance" "app_servers" {
  count                  = 2
  ami                    = var.ami_id
  instance_type          = var.app_instance_type
  subnet_id              = aws_subnet.private_subnet.id
  vpc_security_group_ids = [aws_security_group.private_sg.id]
  key_name               = aws_key_pair.lms_key.key_name

  tags = {
    Name = "LMS-App-Server-${count.index + 1}"
    Role = "app"
  }
}

# 3. Monitoring / Support Server (Private Subnet)
resource "aws_instance" "monitoring_server" {
  ami                    = var.ami_id
  instance_type          = var.app_instance_type
  subnet_id              = aws_subnet.private_subnet.id
  vpc_security_group_ids = [aws_security_group.private_sg.id]
  key_name               = aws_key_pair.lms_key.key_name

  tags = {
    Name = "Monitoring-Support-Server"
    Role = "monitoring"
  }
}
