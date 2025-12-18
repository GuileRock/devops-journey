terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 4.16"
    }
  }
  required_version = ">= 1.2.0"
}

provider "aws" {
  region  = "us-east-1"
  # O Terraform vai pegar as credenciais das variáveis de ambiente automaticamente
}

# --- DATA SOURCE (A Inteligência) ---
# Em vez de colocar o ID da imagem fixo, pedimos à AWS:
# "Me dê a versão mais recente do Ubuntu 22.04"
data "aws_ami" "ubuntu" {
  most_recent = true

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  owners = ["099720109477"] # ID Oficial da Canonical (Dona do Ubuntu)
}

# --- RECURSO (A Máquina) ---
resource "aws_instance" "srv_app" {
  ami           = data.aws_ami.ubuntu.id  # Usa o ID descoberto acima
  instance_type = "t3.micro"              # Free Tier

  tags = {
    Name    = "Servidor-Terraform-DevOps"
    Project = "Curso DevOps Sênior"
  }
}

# --- OUTPUT (A Saída) ---
# Mostra o IP público assim que terminar de criar
output "ip_publico" {
  description = "O IP Publico da nossa maquina na AWS"
  value       = aws_instance.srv_app.public_ip
}
