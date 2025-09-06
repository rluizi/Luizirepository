# Exibe os IDs dos recursos criados
output "ec2_instance_id" {
  description = "The ID of the EC2 instance"
  value       = module.ec2.ec2_instance_id
}

output "s3_bucket_name" {
  description = "The name of the S3 bucket"
  value       = module.s3_bucket.bucket_name
}

output "ecs_cluster_name" {
  description = "The name of the ECS cluster"
  value       = module.ecs_cluster.ecs_cluster_name
}