variable "api_token" {
  type      = string
  sensitive = true
  validation {
    condition     = can(regex("^[A-Za-z0-9_-]{20,}$", var.api_token))
    error_message = "The token must have at least 20 letters, digits, hyphens or underscores."
  }
}
