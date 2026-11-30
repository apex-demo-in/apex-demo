output "vpc_id" {
  description = "ID of the VPC."
  value       = aws_vpc.this.id
}

output "vpc_cidr_block" {
  description = "IPv4 CIDR block of the VPC."
  value       = aws_vpc.this.cidr_block
}

output "private_subnet_id" {
  description = "ID of the private subnet."
  value       = aws_subnet.private.id
}

output "private_route_table_id" {
  description = "ID of the route table associated with the private subnet."
  value       = aws_route_table.private.id
}

output "kms_key_arn" {
  description = "ARN of the customer-managed KMS key used by this stack."
  value       = aws_kms_key.this.arn
}

output "flow_log_group_name" {
  description = "Name of the CloudWatch log group receiving VPC flow logs."
  value       = aws_cloudwatch_log_group.flow_logs.name
}
