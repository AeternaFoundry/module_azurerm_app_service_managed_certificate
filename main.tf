resource "azurerm_app_service_managed_certificate" "app_service_managed_certificates" {
  for_each = var.app_service_managed_certificates

  custom_hostname_binding_id = each.value.custom_hostname_binding_id
  tags                       = each.value.tags

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
      update = timeouts.value.update
    }
  }
}

