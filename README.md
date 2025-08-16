# terraform-aws-webapp-stack

A minimal, reusable Terraform module that creates a VPC, an Application Load Balancer (ALB), and an ECS Fargate service running a container (nginx by default).

## Usage

```hcl
module "webapp" {
  source          = "YOUR_TFC_ORG/webapp-stack/aws"
  version         = "1.0.0"

  app_name        = "orders"
  region          = "us-east-1"
  container_image = "nginx:stable"
  desired_count   = 1

  tags = {
    Owner     = "orders-team"
    Env       = "dev"
    ManagedBy = "terraform"
  }
}
```

## Inputs
- `app_name` (string, required)
- `region` (string, default: `us-east-1`)
- `container_image` (string, default: `nginx:stable`)
- `container_port` (number, default: `80`)
- `desired_count` (number, default: `1`)
- `tags` (map(string), default: `{ ManagedBy = "terraform" }`)

## Outputs
- `alb_dns_name` — public DNS of the ALB

## Example
See `examples/basic`.
