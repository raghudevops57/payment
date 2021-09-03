module "payment" {
  source                = "git::https://dev.azure.com/DevOps-Batches/DevOps57/_git/terraform-mutable//app-components"
  INSTANCE_TYPE         = var.INSTANCE_TYPE
  SPOT_INSTANCE_COUNT   = var.SPOT_INSTANCE_COUNT
  OD_INSTANCE_COUNT     = var.OD_INSTANCE_COUNT
  ENV                   = var.ENV
  COMPONENT             = "payment"
  APP_PORT              = 8080
  LB_RULE_PRIORITY      = 102
  BACKEND               = true
  APP_VERSION           = var.APP_VERSION
}

