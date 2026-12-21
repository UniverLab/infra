output "status_checks_kv_id" {
  description = "KV namespace id backing STATUS_KV in workers/status/wrangler.toml."
  value       = cloudflare_workers_kv_namespace.status_checks.id
}
