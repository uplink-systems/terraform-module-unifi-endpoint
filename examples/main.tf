###################################################################################################
#   main.tf                                                                                       #
###################################################################################################

variable "endpoint" {
  type = map(object({
    mac       = string
    name      = string
    network   = optional(string, null)
    site      = optional(string, null)
    client      = {
      allow_existing            = optional(bool, null)
      blocked                   = optional(bool, null)
      fixed_ap_mac              = optional(string, null)
      fixed_ip                  = optional(string, null)
      fixed_ip_network          = optional(string, null)
      local_dns_record          = optional(string, null)
      groups                    = optional(list(string), null)
      note                      = optional(string, null)
      qos_group_name            = optional(string, null)
      skip_forget_on_destroy    = optional(bool, null)
    }
    radius_user = optional(object({
      enabled                   = optional(bool, true)
      tunnel                  = optional(object({
        config_type             = optional(string, null)
        medium_type             = optional(number, null)
        type                    = optional(number, null)
      }))
      vlan                      = optional(number, null)
    }), { enabled = false })
  }))
}

module "unifi_endpoint" {
  for_each  = var.endpoint
  source    = "github.com/uplink-systems/terraform-module-unifi-endpoint"
  endpoint  = each.value
}
