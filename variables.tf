variable "storage_table_entities" {
  description = <<EOT
Map of storage_table_entities, attributes below
Required:
    - entity
    - partition_key
    - row_key
    - storage_table_id
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    entity           = map(string)
    partition_key    = string
    row_key          = string
    storage_table_id = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.storage_table_entities : (
        can(regex("^(/[^/]+/[^/]+)+$", v.storage_table_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.storage_table_entities : (
        length(v.partition_key) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.storage_table_entities : (
        length(v.row_key) > 0
      )
    ])
    error_message = "must not be empty"
  }
}

