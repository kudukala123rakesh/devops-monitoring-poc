provider "aws" {
  region = var.aws_region
}

# ----------------------------
# Security Group
# ----------------------------
resource "aws_security_group" "poc_sg" {
  name        = "devops-poc-sg"
  description = "Allow required ports"

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "App Port"
    from_port   = 8080
    to_port     = 8080
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Node Exporter"
    from_port   = 9100
    to_port     = 9100
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Prometheus"
    from_port   = 9090
    to_port     = 9090
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Grafana"
    from_port   = 3000
    to_port     = 3000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Alertmanager"
    from_port   = 9093
    to_port     = 9093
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

# ----------------------------
# Key Pair
# ----------------------------
resource "aws_key_pair" "poc_key" {
  key_name   = var.key_name
  public_key = file(var.public_key_path)
}

# ----------------------------
# App EC2
# ----------------------------
resource "aws_instance" "app_server" {
  ami           = var.ami_id
  instance_type = var.instance_type
  key_name      = aws_key_pair.poc_key.key_name
  security_groups = [aws_security_group.poc_sg.name]

  tags = {
    Name = "devops-poc-app-server"
  }
}

# ----------------------------
# Monitoring EC2
# ----------------------------
resource "aws_instance" "monitoring_server" {
  ami           = var.ami_id
  instance_type = var.instance_type
  key_name      = aws_key_pair.poc_key.key_name
  security_groups = [aws_security_group.poc_sg.name]

  tags = {
    Name = "devops-poc-monitoring-server"
  }
}

