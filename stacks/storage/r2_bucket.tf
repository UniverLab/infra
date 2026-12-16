resource "cloudflare_r2_bucket" "univerlab_audits" {
  account_id = var.account_id
  name       = "univerlab-audits"
}


resource "cloudflare_r2_bucket" "univerlab_papers" {
  account_id = var.account_id
  name       = "univerlab-papers"
}

# Signed documents: originals, signed copies and their evidence (univerlab
# functions/api/sign-*.ts, bound to the site as SIGN_DOCS).
resource "cloudflare_r2_bucket" "univerlab_sign" {
  account_id = var.account_id
  name       = "univerlab-sign"
}

# Public library of the lab: papers and guides at library.univerlab.org.
# papers.univerlab.org serves the same bucket and stays for published links.
# R2 creates the DNS record of the domain by itself.
resource "cloudflare_r2_custom_domain" "library" {
  account_id  = var.account_id
  bucket_name = cloudflare_r2_bucket.univerlab_papers.name
  domain      = "library.univerlab.org"
  enabled     = true
  zone_id     = var.zone_id
  min_tls     = "1.2"
}
