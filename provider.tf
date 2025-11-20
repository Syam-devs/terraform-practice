terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.20.0"
    }
  }

  backend "s3"  {
    bucket = "84s-practice-remote-state"
    key    = "test-demo"
    region = "us-east-1"
    encrypt = true
    
  }
}
  
provider "aws" {
  region = "us-east-1" 
}

