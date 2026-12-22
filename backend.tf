terraform {
  backend "s3" {
    bucket       = "prathee-tfstate-ap-se6-01"
    key          = "vpc/terraform.tfstate"
    region       = "us-west-1"
    encrypt      = true
    use_lockfile = true
  }
}
