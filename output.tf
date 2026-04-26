output "instance_public_ip" {
  value = aws_instance.ter-test-instance.public_ip
}

output "vpc_id" {
  value = aws_vpc.ter-test-vpc.id
}

