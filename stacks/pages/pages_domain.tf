resource "cloudflare_pages_domain" "admin_univerlab_org" {
  account_id   = var.account_id
  project_name = cloudflare_pages_project.univerlab.name
  name         = "admin.univerlab.org"
}
