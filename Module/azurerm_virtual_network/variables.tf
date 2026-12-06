variable "vnets" {
  description = "Map of Virtual Network configurations"
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    address_space       = list(string)
    dns_servers         = optional(list(string), ["168.63.129.16"])
    tags                = optional(map(string), {})
  }))
}
