# Terraform Azure Resource Group Module

A reusable Terraform module for provisioning an Azure Resource Group with standardized tagging via `local.common_tags`.

## Features

- Creates an `azurerm_resource_group` resource using configurable name and region variables.
- Applies consistent tagging via `local.common_tags`.
- Exposes the resource group name, location, and ID as outputs for use by downstream modules (e.g., storage accounts, networking, VMs).

## Prerequisites

- [Terraform](https://developer.hashicorp.com/terraform/downloads)
- [Azure CLI](https://learn.microsoft.com/en-us/cli/azure/install-azure-cli) authenticated to your target subscription (`az login`)
- A `locals` block defining `common_tags` in the module (see note below)

> **Note:** This module references `tags = local.common_tags` and declares `var.project_name`. Make sure your module includes a `locals.tf` (or `locals` block) that defines `common_tags`, for example:
> > locals {
>   common_tags = {
>     project = var.project_name
>   }
> }
> ```

## Usage

### Local Module

module "resource_group" {
  source = "./modules/terraform-azure-resourcegroup"

  resource_group_name = "rg-myproject-dev"
  location            = "South Africa North"
  project_name        = "myproject"
}
