# App Service Module

Creates an Azure App Service Plan and Linux Web App. The web app shows a default placeholder page until an application is deployed.

## Usage

```hcl
module "webapp" {
  source = "./modules/app_service"

  name                = "my-webapp-123"
  resource_group_name = "se-rg"
  location            = "eastus"
  sku_name            = "B1"

  app_settings = {
    "ENVIRONMENT" = "workshop"
  }

  tags = {
    environment = "workshop"
  }
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|----------|
| name | Web app name (globally unique) | string | — | yes |
| resource_group_name | Resource group name | string | — | yes |
| location | Azure region | string | — | yes |
| sku_name | App Service Plan SKU (F1, B1, S1, etc.) | string | `B1` | no |
| always_on | Keep app always running | bool | `true` | no |
| app_settings | Application settings | map(string) | `{}` | no |
| tags | Resource tags | map(string) | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| app_id | Web app resource ID |
| default_hostname | Default hostname |
| app_name | Web app name |
| service_plan_id | App Service Plan ID |
| outbound_ip_addresses | Outbound IPs |
