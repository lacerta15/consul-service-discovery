datacenter = "dc1"
data_dir   = "/opt/consul"
log_level  = "INFO"
server     = true
bootstrap_expect = 3

bind_addr   = "0.0.0.0"
client_addr = "0.0.0.0"

ui_config {
  enabled = true
}

connect {
  enabled = true
}

acl {
  enabled        = true
  default_policy = "deny"
  enable_token_persistence = true
}

encrypt = "YOUR_BASE64_GOSSIP_KEY"

retry_join = [
  "consul-server-1",
  "consul-server-2",
  "consul-server-3"
]

telemetry {
  prometheus_retention_time = "24h"
  disable_hostname           = true
}
