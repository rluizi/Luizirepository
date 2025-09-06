variable "instance_type" {
  description = "The EC2 instance type"
  type        = string
  default     = "t2.micro"
}

variable "security_group_id" {
  description = "The security group ID for the EC2 instance"
  type        = string
}

variable "public_subnet_id" {
  description = "The public subnet ID for the EC2 instance"
  type        = string
}