terraform {
  backend "s3" {
    bucket         = "my-unique-terraform-state-bucket-12345"
    key            = "terraform.tfstate"
    region         = "us-east-1"
    encrypt        = true
    dynamodb_table = "terraform-lock-table"
  }
}