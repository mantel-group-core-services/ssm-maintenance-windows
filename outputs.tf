################################################################################
# Resource Group outputs
################################################################################

output "resource_group_id" {
  description = "The id of the resource group that is used as the target for the maintenance window. Null when target_all_instances = true."
  value       = var.target_all_instances ? null : aws_resourcegroups_group.main[0].id
}
output "resource_group_name" {
  description = "The name of the resource group that is used as the target for the maintenance window. Null when target_all_instances = true."
  value       = var.target_all_instances ? null : aws_resourcegroups_group.main[0].name
}

################################################################################
# Maintenance Window Target
################################################################################

output "maintenance_window_target" {
  description = "The id of the SSM maintenance window target"
  value       = local.window_target_id
}
