datacenter = "dc1"
data_dir   = "/opt/consul"
log_level  = "INFO"
server     = false

retry_join = ["consul-server-1", "consul-server-2", "consul-server-3"]
encrypt    = "YOUR_BASE64_GOSSIP_KEY"
