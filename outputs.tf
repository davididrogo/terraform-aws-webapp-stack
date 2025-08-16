output "alb_dns_name" {
  description = "Public DNS name of the Application Load Balancer."
  value       = module.alb.lb_dns_name
}
