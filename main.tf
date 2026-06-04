resource "azurerm_service_plan" "this" {
  name                = "${var.name}-plan"
  resource_group_name = var.resource_group_name
  location            = var.location
  os_type             = "Linux"
  sku_name            = var.sku_name

  tags = var.tags
}

resource "azurerm_linux_web_app" "this" {
  name                = var.name
  resource_group_name = var.resource_group_name
  location            = var.location
  service_plan_id     = azurerm_service_plan.this.id
  https_only          = var.https_only

  site_config {
    always_on           = var.sku_name != "F1" ? var.always_on : false
    minimum_tls_version = var.minimum_tls_version
  }

  app_settings = var.app_settings

  tags = var.tags
}

