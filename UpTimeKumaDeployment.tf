terraform {
    required_providers {
      azurerm = {
        source = "hashicorp/azurerm"
        version ="4.61.0"
      }
    }
}

provider "azurerm"{
    features{}
    subscription_id = ""
}


resource "azurerm_resource_group" "rg"{
    name = "rg-uptime-kuma"
    location = var.resource_group_location
}

resource "azurerm_app_service_plan" "kuma-asp"{
    name = "kuma-app-service-plan"
    location  = var.resource_group_location
    resource_group_name = azurerm_resource_group.rg.name
    kind = "Linux"
    reserved = true
    sku {
        tier = "Basic"
        size = "B1"
    }
}
resource "azurerm_linux_web_app" "kuma-webapp" {
    name = "kuma-app-WildPoro"
    location = var.resource_group_location
    resource_group_name = azurerm_resource_group.rg.name
    service_plan_id = azurerm_app_service_plan.kuma-asp.id
    
    site_config {
        minimum_tls_version = "1.2"
        application_stack {
            docker_image_name = "louislam/uptime-kuma:2"
            docker_registry_url = "https://index.docker.io"
        }
    }
    
    app_settings = {
        WEBSITES_PORT = "3001"
        WEBSITES_ENABLE_APP_SERVICE_STORAGE = "true"
    }
}
