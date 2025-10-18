terraform {
  backend "s3" {
    bucket  = "w7-ap-tera-bucket"
    key     = "10thweek/terraform.state"
    region  = "us-east-1"
    encrypt = true
  }
}
