# This file tells Terraform to download the AWS plugin and 
# specifies which region to deploy your infrastructure into

terraform {
    required_providers {
        aws = {
            source = "hashicorp/aws"
            version = "~> 6.0"
        }
    }
}

provider "aws" {
  region = "ap-south-1"
}