# Bloco que define o "Provider" (quem faz o serviço)
# Neste caso, usaremos o provider "local" para gerir arquivos na própria VM
resource "local_file" "meu_arquivo_secreto" {
  filename = "/home/devops/segredo.txt"
  content  = "Esta mensagem foi gerada automaticamente pelo Terraform! IaC é vida."
  file_permission = "0600" # Apenas o dono pode ler
}
