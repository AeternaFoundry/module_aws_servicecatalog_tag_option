variable "servicecatalog_tag_options" {
  description = <<EOT
Map of servicecatalog_tag_options, attributes below
Required:
    - key
    - value
Optional:
    - active
    - region
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    key    = string
    value  = string
    active = optional(bool)
    region = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
}

