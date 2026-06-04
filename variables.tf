variable "name" {
  description = "Name of the web app (must be globally unique)"
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
  default     = "se-rg"
}

variable "location" {
  description = "Azure region"
  type        = string
  default     = "westus2"
}

variable "sku_name" {
  description = "SKU for the App Service Plan (F1, B1, B2, S1, P1v2, etc.)"
  type        = string
  default     = "B1"
}

variable "always_on" {
  description = "Keep the app always running"
  type        = bool
  default     = true
}

variable "app_settings" {
  description = "Application settings (environment variables)"
  type        = map(string)
  default     = {}
}

variable "https_only" {
  description = "Redirect all HTTP traffic to HTTPS"
  type        = bool
  default     = false
}

variable "minimum_tls_version" {
  description = "Minimum TLS version (1.0, 1.1, 1.2)"
  type        = string
  default     = "1.0"
}

variable "tags" {
  description = "Tags to apply to resources"
  type        = map(string)
  default     = {}
}
