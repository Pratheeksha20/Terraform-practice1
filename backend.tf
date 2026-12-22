terraform {
  backend "s3" {
    bucket       = "swathi-tfstate-ap-se6-01"
    key          = "vpc/terraform.tfstate"
    region       = "ap-southeast-6"
    encrypt      = true
    use_lockfile = true
  }
}