variable "app_name" {
  description = "Application name used for resource naming."
  type        = string
}

variable "region" {
  description = "AWS region for all resources."
  type        = string
  default     = "us-east-1"
}

variable "container_image" {
  description = "ECS container image (e.g., nginx:stable)."
  type        = string
  default     = "nginx:stable"
}

variable "container_port" {
  description = "Container port to expose."
  type        = number
  default     = 80
}

variable "desired_count" {
  description = "Number of ECS tasks to run."
  type        = number
  default     = 1
}

variable "tags" {
  description = "Common resource tags."
  type        = map(string)
  default     = { ManagedBy = "terraform" }
}
