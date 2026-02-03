terraform {
  required_version = ">= 1.5"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0"
    }
  }
}

provider "aws" {
  region = "ap-northeast-1"
}

resource "aws_s3_bucket" "demo" {
  bucket = "tf-import-demo-2-yonta-sandbox"
}

# import {
#   to = aws_s3_bucket.demo
#   id = "tf-import-demo-2-yonta-sandbox"
# }
