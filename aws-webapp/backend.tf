terraform {
  backend "s3" {
    bucket         = "g12-studybot-tfstate"
    key            = "webapp/terraform.tfstate"
    region         = "ap-southeast-1"
    dynamodb_table = "terraform-lock"
    encrypt        = true
  }
}