#checkov:skip=CKV_AZURE_183:This lab intentionally uses Azure-provided DNS (168.63.129.16); add Azure DNS Private Resolver for hybrid/custom DNS requirements.
resource "azurerm_virtual_network" "vnet" {
  #checkov:skip=CKV_AZURE_183:Azure-provided DNS is intentional for this isolated lab; use Azure DNS Private Resolver for hybrid/custom DNS.
  for_each = var.vnets

  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  address_space       = each.value.address_space
  dns_servers         = each.value.dns_servers
  tags                = lookup(each.value, "tags", {})
}
