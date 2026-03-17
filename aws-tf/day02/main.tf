# Configure AWS provider
provider aws {
    region = "us-east-1"
    profile = "terraform-practice"
}

# Creating a aws VPC
# keyword resource_type resource_name
# keyword: resource
# resource_type: type of aws resource "aws_vpc"
# resource_name: "main" used to reference resouce locally
resource "aws_vpc" "main" {
  cidr_block = "10.0.0.0/16"
}