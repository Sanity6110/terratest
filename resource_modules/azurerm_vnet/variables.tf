#---------------------------------------------------------
# RESOURCE GROUP
#---------------------------------------------------------

variable "rg_name" {
  default = ""
}
variable "location" {
  default = ""
}


#---------------------------------------------------------
#  VNET 
#---------------------------------------------------------

variable "vnet_name" {
  default = ""
}
variable "vnet_address_space" {
  default = ""
}
variable "vnet_dns_servers" {
  default = ""
}

variable "enable_flow_logs" {
  description = "Enable Virtual Network Flow Logs"
  type        = bool
  default     = false
}

variable "flowlog_retention_days" {
  description = "Flow Log retention period in days"
  type        = number
  default     = 0
}

variable "kentik_storageaccount_id" {
  description = "Storage Account ID where flow logs are written"
  type        = string
  default     = ""
}

variable "is_secondary_network" {
  default = false
  type    = bool
}
