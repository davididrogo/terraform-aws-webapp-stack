#############################################
# VPC
#############################################
module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "~> 5.0"

  name = "${var.app_name}-vpc"
  cidr = "10.0.0.0/16"

  azs             = ["${var.region}a", "${var.region}b"]
  public_subnets  = ["10.0.1.0/24", "10.0.2.0/24"]

  enable_nat_gateway = false
  tags = var.tags
}

#############################################
# ALB
#############################################
module "alb" {
  source  = "terraform-aws-modules/alb/aws"
  version = "~> 9.0"

  name               = "${var.app_name}-alb"
  load_balancer_type = "application"

  vpc_id  = module.vpc.vpc_id
  subnets = module.vpc.public_subnets

  tags = var.tags

  listeners = {
    http = {
      port     = 80
      protocol = "HTTP"
      forward  = ["${var.app_name}-tg"]
    }
  }

  target_groups = {
    "${var.app_name}-tg" = {
      backend_protocol = "HTTP"
      backend_port     = var.container_port
      target_type      = "ip"
      health_check     = { path = "/" }
      tags             = var.tags
    }
  }
}

#############################################
# ECS Fargate
#############################################
module "ecs" {
  source  = "terraform-aws-modules/ecs/aws"
  version = "~> 5.0"

  cluster_name               = "${var.app_name}-cluster"
  create_ecs                 = true
  fargate_capacity_providers = ["FARGATE"]

  services = {
    "${var.app_name}" = {
      cpu               = 256
      memory            = 512
      desired_count     = var.desired_count
      enable_execute_command = false

      task_definition = {
        network_mode = "awsvpc"
        container_definitions = {
          app = {
            image = var.container_image
            essential = true
            port_mappings = [
              { containerPort = var.container_port, hostPort = var.container_port }
            ]
            environment = []
          }
        }
      }

      subnet_ids         = module.vpc.public_subnets
      security_group_ids = [module.alb.security_group_id]
      target_groups      = [{ name = "${var.app_name}-tg" }]
      assign_public_ip   = true
    }
  }

  tags = var.tags
}
