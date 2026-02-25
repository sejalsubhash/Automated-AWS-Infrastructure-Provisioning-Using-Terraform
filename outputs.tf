output "instance_public_ip" {
    description = "The public IP address of the EC2 instance."
    value       = aws_instance.my_instance.*.public_ip
}

output "instance_id" {
    description = "The ID of the EC2 instance."
    value       = aws_instance.my_instance.*.id
}

output "vpc_id" {
    description = "The ID of the VPC."
    value       = aws_vpc.my_vpc.id
  
}

