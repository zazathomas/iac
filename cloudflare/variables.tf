variable "cloudflare_account_id" {
  description = "Cloudflare account ID that owns the z3cyber.dev zone."
  type        = string
}

variable "cloudflare_zone_id" {
  description = "Existing Cloudflare zone ID for z3cyber.dev."
  type        = string
}
