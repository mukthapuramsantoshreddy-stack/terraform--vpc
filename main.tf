resource "aws_vpc" "tf_vpc"{
    cidr_block = "10.0.0.0/24"
    instance_tenancy = "default"

tags = {
    Name = "santhosh vpc"
}
}
# Public Subnet
resource "aws_subnet" "public_1" {
vpc_id = aws_vpc.tf_vpc.id
cidr_block = "10.0.0.0/26"
map_public_ip_on_launch = true
tags = {
Name = "public-subnet1_"
}
}
resource "aws_subnet" "public_2" {
    vpc_id = aws_vpc.tf_vpc.id
    cidr_block = "10.0.0.64/26"
    map_public_ip_on_launch = true
    tags = {
        Name = "public-subnet2"
    } 
}
resource "aws_subnet" "private_1" {
    vpc_id = aws_vpc.tf_vpc.id
    cidr_block = "10.0.0.128/26"
    map_public_ip_on_launch = false
    tags = {
        Name = "private-subnet-1"
    } 
}
resource "aws_subnet" "private_2" {
    vpc_id = aws_vpc.tf_vpc.id
    cidr_block = "10.0.0.192/26"
    map_public_ip_on_launch = false
    tags = {
        Name = "private-subnet-2"
    } 
}



  
