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
  loki_aws_access_key          = "<loki-aws-access-key>"
  loki_aws_secret_key          = "<loki-aws-secret-key>"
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