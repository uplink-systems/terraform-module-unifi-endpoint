###################################################################################################
#   main.tf                                                                                       #
###################################################################################################

resource "unifi_client" "client" {
    mac                         = var.endpoint.mac
    name                        = var.endpoint.name
    network_id                  = var.endpoint.network == null ? null : data.unifi_network.network[0].id
    site                        = var.endpoint.site
    allow_existing              = var.endpoint.client.allow_existing == null ? true : var.endpoint.client.allow_existing
    blocked                     = var.endpoint.client.blocked == null ? false : var.endpoint.client.blocked
    dev_id_override             = var.endpoint.client.dev_id_override == null ? 0 : var.endpoint.client.dev_id_override
    fixed_ap_mac                = var.endpoint.client.fixed_ap_mac
    fixed_ip                    = var.endpoint.client.fixed_ip
    fixed_ip_network_id         = var.endpoint.client.fixed_ip_network == null ? null : data.unifi_network.fixed_ip_network[0].id
    groups                      = var.endpoint.client.groups
    local_dns_record            = var.endpoint.client.fixed_ip == null ? null : var.endpoint.client.local_dns_record
    note                        = var.endpoint.client.note
    qos_rate                    = var.endpoint.client.qos_group_name == null ? null : {"id" = data.unifi_client_qos_rate.client_qos_rate[0].id}
    skip_forget_on_destroy      = var.endpoint.client.skip_forget_on_destroy == null ? false : var.endpoint.client.skip_forget_on_destroy
}

resource "unifi_radius_user" "radius_user" {
    count                       = var.endpoint.radius_user.enabled ? 1 : 0
    name                        = upper(join("", (split(":", var.endpoint.mac))))
    password                    = upper(join("", (split(":", var.endpoint.mac))))
    network_id                  = var.endpoint.network == null ? null : data.unifi_network.network[0].id
    site                        = var.endpoint.site
    tunnel                      = {
        config_type                 = var.endpoint.radius_user.tunnel.config_type
        medium_type                 = var.endpoint.radius_user.tunnel.medium_type
        type                        = var.endpoint.radius_user.tunnel.type
    }
    vlan                        = var.endpoint.radius_user.vlan
    depends_on                  = [ unifi_client.client ]
}
