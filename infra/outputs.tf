output "vpc_id" {
  description = "VPC ID"
  value       = module.vpc.vpc_id
}

output "service_url" {
  description = "Public URL of the service via the load balancer"
  value       = "http://${module.ecs_service.alb_dns_name}"
}

output "ecs_cluster_id" {
  description = "ECS cluster ID"
  value       = module.ecs_service.cluster_id
}

output "log_group" {
  description = "CloudWatch log group for the service"
  value       = module.ecs_service.log_group_name
}
