module "webapp" {
  source          = "../.."
  app_name        = "orders"
}

output "alb_dns_name" {
  value = module.webapp.alb_dns_name
}
