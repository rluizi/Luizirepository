resource "aws_secretsmanager_secret" "workfiapiac" {
  name = var.secret_name
}

resource "aws_secretsmanager_secret_version" "workfiapiac" {
  secret_id     = aws_secretsmanager_secret.workfiapiac.id
  secret_string = var.secret_value
}