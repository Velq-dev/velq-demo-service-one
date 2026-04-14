variable "aws_region" {
  description = "AWS region to deploy into"
  type        = string
  default     = "us-east-1"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "prod"
}

variable "container_image" {
  description = "Docker image URI for service-one"
  type        = string
}

variable "desired_count" {
  description = "Number of ECS task instances"
  type        = number
  default     = 2
}

variable "app_version" {
  description = "Application version tag"
  type        = string
  default     = "latest"
}
