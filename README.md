# Azure Network Interface Terraform Module

<p align="center">
  <img src="https://img.shields.io/badge/Terraform-%3E%3D1.5-7B42BC?logo=terraform&logoColor=white" alt="Terraform">
  <img src="https://img.shields.io/badge/Azure-AzureRM-0078D4?logo=microsoftazure&logoColor=white" alt="Azure">
</p>

Reusable Terraform module to create Azure Network Interfaces using an environment-based naming convention.

## Features

- Create multiple Network Interfaces using `for_each`.
- Environment-based NIC naming.
- Existing Resource Group lookup using Data Sources.
- Existing Subnet lookup using Data Sources.
- Optional Public IP lookup.
- Supports multiple IP configurations.
- Supports dynamic and static private IP allocation.
- Optional IP forwarding.
- Optional accelerated networking.
- Configurable resource timeouts.

## Naming Convention

```text
<environment>-nic-<resource-name>
```

| Environment | Resource Name | Generated NIC |
|---|---|---|
| Dev | frontend | dev-nic-frontend |
| UAT | frontend | uat-nic-frontend |
| Prod | frontend | prod-nic-frontend |

## Data Sources

The module uses the following Azure Data Sources:

- `azurerm_resource_group`
- `azurerm_subnet`
- `azurerm_public_ip` (optional)

These look up existing Azure resources before creating the NIC.

## Example Input

```hcl
environment = "dev"

network_interfaces = {
  frontend = {
    name                 = "frontend"
    resource_group_name  = "india"
    location             = "East US"
    virtual_network_name = "frontend"
    subnet_name          = "frontend"
    public_ip_name       = "app1"

    ip_configurations = [
      {
        name                          = "internal"
        private_ip_address_allocation = "Dynamic"
        primary                       = true
      }
    ]
  }
}
```

## Root Module Call

```hcl
module "network_interfaces" {
  source = "../../modules/network-interface"

  environment        = var.environment
  network_interfaces = var.network_interfaces
}
```

## Terraform Commands

```bash
terraform init
terraform fmt -recursive
terraform validate
terraform plan
terraform apply
```

## Important Notes

- Resource Group, VNet, Subnet and optional Public IP must already exist.
- Provide resource name suffixes without environment prefixes.
- Public IP is optional.
- Review the Terraform plan before applying infrastructure changes.
- Use separate state files for Dev, UAT and Prod.

## Author

**Sukhjiwan Singh**

[GitHub Profile](https://github.com/SukhjiwanSinghAulakh)  
