variable "region" {
  default = "us-east-1"
}

// VPC
variable "vpc_cidr" {
  default = "10.0.0.0/22"
}

variable "vpc_name" {
  default = "test-vpc"
}


// subnet CIDR
variable "public-subnet-1_cidr" {
  default = "10.0.0.0/24"
}

variable "public-subnet-2_cidr" {
  default = "10.0.1.0/24"
}

variable "private-subnet-1_cidr" {
  default = "10.0.2.0/24"
}

variable "private-subnet-2_cidr" {
  default = "10.0.3.0/24"
}

// Availability zones 
variable "public-AZ" {
  default = "us-east-1a"
}

variable "private-AZ" {
  default = "us-east-1b"
}

variable "instance_type" {
  default = "t3.micro"
}