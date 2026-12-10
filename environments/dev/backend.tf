terraform {
  backend "s3" {
    bucket         = "your-unique-terraform-state-bucket" # Замени на свой S3
    key            = "dev/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-locks"
    encrypt        = true
  }
}
