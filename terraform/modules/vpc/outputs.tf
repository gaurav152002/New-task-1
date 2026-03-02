output "vpc_id" {
  value = aws_vpc.gaurav-task-new1-vpc.id
}

output "public_subnet_id" {
  value = aws_subnet.gaurav-task-new1-public-subnet.id
}