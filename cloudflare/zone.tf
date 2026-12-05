resource "cloudflare_zone" "this" {
  name = "z3cyber.dev"

  account = {
    id = var.cloudflare_account_id
  }

  type = "full"

  lifecycle {
    prevent_destroy = true
  }
}
