module "cart" {
  source                = "git::https://dev.azure.com/DevOps-Batches/DevOps57/_git/terraform-immutable//app-components"
  INSTANCE_TYPE         = var.INSTANCE_TYPE
  ENV                   = var.ENV
  COMPONENT             = "payment"
  APP_PORT              = 8080
  LB_RULE_PRIORITY      = 300
  BACKEND               = true
  APP_VERSION           = var.APP_VERSION
  CAPACITY              = var.CAPACITY
  CAP_MIN               = var.CAP_MIN
  CAP_MAX               = var.CAP_MAX
}

