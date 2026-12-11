variable "subnet_cidr_block" {
  type    = string
  default = "10.0.1.0/24"
  validation {
    condition     = can(cidrhost(var.subnet_cidr_block, 0))
    error_message = "The subnet_cidr_block must be a valid CIDR such as 10.0.0.0/24."
  }
}
output "result" { value = var.subnet_cidr_block }
