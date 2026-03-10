variable "prefix" {
  description = "Prefix used for all resource names."
  type        = string
  default     = "demo"
}

variable "location" {
  description = "Azure region."
  type        = string
  default     = "westeurope"
}

variable "admin_username" {
  description = "Admin username for the Linux VMs"
  type        = string
  default     = "azureuser"
}

variable "admin_ssh_public_key" {
  description = "SSH pub key to access the Linux VMs."
  type        = string
}

variable "vm_size" {
  type        = string
  default     = "Standard_B2ls_v2"
}

variable "ssh_source_address_prefix" {
  description = "CIDR block allowed to SSH to the web VM."
  type        = string
  default     = "0.0.0.0/0"
}

variable "tags" {
  description = "Common tags for all resources."
  type        = map(string)
  default = {
    Environment = "assignment"
    Project     = "demo-arch"
  }
}
