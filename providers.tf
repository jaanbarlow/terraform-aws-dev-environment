terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}
provider "aws" {
  region = "eu-north-1"
  #shared_config_files      = ["/Users/jaanbarlow/.aws/conf"]
  shared_credentials_files = ["/Users/jaanbarlow/.aws/credentials"]
  profile                  = "jaan"
}

