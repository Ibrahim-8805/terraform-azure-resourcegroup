module "resource_group" {
    source              = "git::ssh://git@github.com/ibrahim-8805/terraform-azure-resourcegroup.git"
    resource_group_name = var.resource_group_name
    project_name        = var.project_name
  
}