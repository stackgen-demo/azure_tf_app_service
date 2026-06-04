output "app_id" {
  description = "ID of the web app"
  value       = azurerm_linux_web_app.this.id
}

output "default_hostname" {
  description = "Default hostname of the web app"
  value       = azurerm_linux_web_app.this.default_hostname
}

output "app_name" {
  description = "Name of the web app"
  value       = azurerm_linux_web_app.this.name
}

output "service_plan_id" {
  description = "ID of the App Service Plan"
  value       = azurerm_service_plan.this.id
}

output "outbound_ip_addresses" {
  description = "Outbound IP addresses of the web app"
  value       = azurerm_linux_web_app.this.outbound_ip_addresses
}
