provider "aws" {
    region = "ap-south-1"  
}
resource "aws_s3_bucket" "terraformtest" {
  bucket = "terraformtesttry12345"
  tags = {
    name = "terraformtestbucket"
    environment = "dev"
  }
}
resource "aws_s3_account_public_access_block" "block" {
  block_public_acls = true
  block_public_policy = true
  ignore_public_acls = true
  restrict_public_buckets = true
}