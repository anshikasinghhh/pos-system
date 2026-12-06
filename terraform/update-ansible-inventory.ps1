
$ErrorActionPreference = "Stop"

# Read both EC2 public IPs from Terraform
$SmartPOSIP = terraform output -raw smartpos_public_ip
$NagiosIP = terraform output -raw nagios_public_ip

if (-not $SmartPOSIP -or -not $NagiosIP) {
    throw "Could not retrieve both EC2 public IPs from Terraform."
}

# Locate the Ansible inventory file
$InventoryPath = Join-Path $PSScriptRoot "..\ansible\inventory.ini"

# Generate inventory for both servers
$InventoryContent = @(
    "[smartpos]"
    "smartpos-server ansible_host=$SmartPOSIP"
    ""
    "[nagios]"
    "nagios-server ansible_host=$NagiosIP"
    ""
    "[all:vars]"
    "ansible_user=ubuntu"
    "ansible_ssh_private_key_file=/home/anshi/.ssh/pos.pem"
)

# Save the inventory
$InventoryContent | Set-Content -Path $InventoryPath -Encoding ascii

Write-Host "Ansible inventory updated successfully."
Write-Host "SmartPOS IP: $SmartPOSIP"
Write-Host "Nagios IP: $NagiosIP"
Write-Host "Inventory: $InventoryPath"
