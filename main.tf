# VPC
resource "aws_vpc" "sp-rf-main" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_hostnames = true
  enable_dns_support   = true
  tags                 = { Name = "Refactoring-Netzwerk-VPC" }
}

# Internet Gateway
resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.schulprojekt_vpc.id
  tags   = { Name = "Main-IGW" }
}

# Subnetze
resource "aws_subnet" "dmz" {
  vpc_id            = aws_vpc.schulprojekt_vpc.id
  cidr_block        = "10.0.1.0/24"
  availability_zone = "eu-central-1a"
  tags              = { Name = "ZONE-DMZ" }
}

resource "aws_subnet" "wlan_internal" {
  vpc_id            = aws_vpc.schulprojekt_vpc.id
  cidr_block        = "10.0.2.0/24"
  availability_zone = "eu-central-1a"
  tags              = { Name = "ZONE-WLAN-INTERNAL" }
}

resource "aws_subnet" "client" {
  vpc_id            = aws_vpc.schulprojekt_vpc.id
  cidr_block        = "10.0.3.0/24"
  availability_zone = "eu-central-1a"
  tags              = { Name = "ZONE-CLIENT" }
}