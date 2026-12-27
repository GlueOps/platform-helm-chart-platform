Below will is an example of how to generate the helm values for the platform helm chart

```hcl
module "glueops_platform_helm_values" {
  source                       = "git::https://github.com/GlueOps/platform-helm-chart-platform.git"
  dex_github_client_id         = "<dex-github-client-id>"
  dex_github_client_secret     = "<dex-github-client-secret>"
  dex_argocd_client_secret     = "<dex-argocd-client-secret>"
  dex_grafana_client_secret    = "<dex-grafana-client-secret>"
  dex_vault_client_secret      = "<dex-vault-client-secret>"
  vault_aws_access_key         = "<vault-aws-access-key>"
  vault_aws_secret_key         = "<vault-aws-secret-key>"
  # object storage for the monitoring stack, as YAML strings (any indentation; quote values that could parse as numbers)
  loki_storage                 = "bucketNames:\n  chunks: <bucket>\n  ruler: <bucket>\n  admin: <bucket>\ntype: s3\ns3:\n  s3: <bucket>\n  endpoint: https://<s3 endpoint>\n  region: us-east-1\n  accessKeyId: <key>\n  secretAccessKey: <secret>\n  s3ForcePathStyle: false\n  insecure: false\n"
  thanos_storage               = "type: s3\nconfig:\n  bucket: <bucket>\n  endpoint: <s3 endpoint>\n  access_key: <key>\n  secret_key: <secret>\n"
  tempo_storage                = "backend: s3\ns3:\n  bucket: <bucket>\n  endpoint: <s3 endpoint>\n  access_key: <key>\n  secret_key: <secret>\n  insecure: false\n"
  loki_exporter_aws_access_key = "<loki-exporter-aws-access-key>"
  loki_exporter_aws_secret_key = "<loki-exporter-aws-secret-key>"
  certmanager_aws_access_key   = "<certmanager-aws-access-key>"
  certmanager_aws_secret_key   = "<certmanager-aws-secret-key>"
  externaldns_aws_access_key   = "<externaldns-aws-access-key>"
  externaldns_aws_secret_key   = "<externaldns-aws-secret-key>"
  glueops_root_domain          = "onglueops.com"
  cluster_environment          = "nonprod"
  aws_region                   = "us-west-2"
  tenant_key                   = "<tenant-key>"
  opsgenie_api_key             = "<opsgenie-api-key>"
}

output "glueops_platform_helm_values" {
    value = module.glueops_platform_helm_values.helm_values
}
```