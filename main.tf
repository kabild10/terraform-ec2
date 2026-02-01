provider "aws" {
  region = "ap-south-1"
}

# -----------------------------
# Apache Servers
# -----------------------------
resource "aws_instance" "apache" {
  count                   = 2
  ami                     = "ami-019715e0d74f695be"   # Ubuntu AMI
  instance_type           = "t3.micro"
  availability_zone       = element(["ap-south-1a", "ap-south-1b"], count.index)

  key_name                = "25nov25-dell-bc-mumbai"
  vpc_security_group_ids  = ["sg-027a3c30fae818626"]

  tags = {
    Name = "Apache-${count.index + 1}"
    Role = "apache"
  }
}

# -----------------------------
# Nginx Servers
# -----------------------------
resource "aws_instance" "nginx" {
  count                   = 2
  ami                     = "ami-019715e0d74f695be"   # Ubuntu AMI
  instance_type           = "t3.micro"
  availability_zone       = element(["ap-south-1a", "ap-south-1b"], count.index)

  key_name                = "25nov25-dell-bc-mumbai"
  vpc_security_group_ids  = ["sg-027a3c30fae818626"]

  tags = {
    Name = "Nginx-${count.index + 1}"
    Role = "nginx"
  }
}

# -----------------------------
# Outputs (for Ansible & Jenkins)
# -----------------------------
output "apache_public_ips" {
  value = aws_instance.apache[*].public_ip
}

output "nginx_public_ips" {
  value = aws_instance.nginx[*].public_ip
}
