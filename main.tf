resource "aws_servicecatalog_tag_option" "servicecatalog_tag_options" {
  for_each = var.servicecatalog_tag_options

  key    = each.value.key
  value  = each.value.value
  active = each.value.active
  region = each.value.region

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

