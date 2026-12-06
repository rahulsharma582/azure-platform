module "resource_groups" {
  source = "../Module/azurerm_resource_group"

  resource_groups = var.resource_groups
}

module "vnets" {
  source     = "../Module/azurerm_virtual_network"
  depends_on = [module.resource_groups]

  vnets = var.vnets
}

module "subnets" {
  source     = "../Module/azurerm_subnet"
  depends_on = [module.vnets]

  subnets = var.subnets
}

module "nsgs" {
  source     = "../Module/azurerm_network_security_group"
  depends_on = [module.resource_groups]

  nsgs = var.nsgs
}

# Associate an NSG to each subnet that declares nsg_key.
resource "azurerm_subnet_network_security_group_association" "subnet_nsg" {
  for_each = {
    for key, subnet in var.subnets : key => subnet
    if subnet.nsg_key != null
  }

  subnet_id                 = module.subnets.subnets[each.key].id
  network_security_group_id = module.nsgs.nsgs[each.value.nsg_key].id
}

module "virtual_machines" {
  source     = "../Module/azurerm_virtual_machine"
  depends_on = [module.subnets, module.nsgs]

  virtual_machines = {
    for k, vm in var.virtual_machines : k => {
      name                            = vm.name
      location                        = vm.location
      resource_group_name             = vm.resource_group_name
      subnet_id                       = module.subnets.subnets[vm.subnet_key].id
      network_security_group_id       = vm.nsg_key != null ? module.nsgs.nsgs[vm.nsg_key].id : null
      size                            = vm.size
      admin_username                  = vm.admin_username
      admin_password                  = vm.admin_password
      disable_password_authentication = vm.disable_password_authentication
      ssh_public_key                  = vm.ssh_public_key
      os_disk_storage_account_type    = vm.os_disk_storage_account_type
      os_disk_caching                 = vm.os_disk_caching
      os_disk_size_gb                 = vm.os_disk_size_gb
      image_publisher                 = vm.image_publisher
      image_offer                     = vm.image_offer
      image_sku                       = vm.image_sku
      image_version                   = vm.image_version
      tags                            = vm.tags
    }
  }
}
