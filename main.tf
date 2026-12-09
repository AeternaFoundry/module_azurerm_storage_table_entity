resource "azurerm_storage_table_entity" "storage_table_entities" {
  for_each = var.storage_table_entities

  entity           = each.value.entity
  partition_key    = each.value.partition_key
  row_key          = each.value.row_key
  storage_table_id = each.value.storage_table_id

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

