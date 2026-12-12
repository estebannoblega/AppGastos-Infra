output "appgastos_vm_id" {
  value = proxmox_virtual_environment_vm.appgastos.vm_id
}

output "appgastos_ipv4" {
  value = try(proxmox_virtual_environment_vm.appgastos.ipv4_addresses[1][0], null)
}
