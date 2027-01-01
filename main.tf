terraform {
  required_providers {
    http = {
      source = "hashicorp/http"
    }
    local = {
      source = "hashicorp/local"
    }
  }
}


variable "aws_region" {
  description = "AWS region"
}

variable "vault_aws_access_key" {
  description = "AWS access key for Vault"
}

variable "vault_aws_secret_key" {
  description = "AWS secret key for Vault"
}

variable "externaldns_aws_access_key" {
  description = "AWS access key for external DNS"
}

variable "externaldns_aws_secret_key" {
  description = "AWS secret key for external DNS"
}

variable "certmanager_aws_access_key" {
  description = "AWS access key for cert manager"
}

variable "certmanager_aws_secret_key" {
  description = "AWS secret key for cert manager"
}

variable "tls_cert_backup_aws_access_key" {
  description = "AWS access key for cert manager"
}

variable "tls_cert_backup_aws_secret_key" {
  description = "AWS secret key for cert manager"
}

variable "vault_backup_s3_key_prefix" {
  description = "S3 bucket backup folder prefix for vault"
}

variable "tls_cert_backup_s3_key_prefix" {
  description = "S3 bucket backup folder prefix for tls"
}

variable "tls_cert_restore_exclude_namespaces" {
  description = "Namespaces to exclude during tls restore"
}

variable "tls_cert_restore_aws_access_key" {
  description = "AWS access key for cert manager"
}

variable "tls_cert_restore_aws_secret_key" {
  description = "AWS secret key for cert manager"
}

variable "dex_github_client_id" {
  description = "Dex GitHub client ID"
}

variable "dex_github_client_secret" {
  description = "Dex GitHub client secret"
}

variable "dex_argocd_client_secret" {
  description = "Dex Argocd client secret"
}

variable "dex_grafana_client_secret" {
  description = "Dex Grafana client secret"
}


variable "dex_vault_client_secret" {
  description = "Dex Vault client secret"
}

variable "dex_oauth2_client_secret" {
  description = "Dex Oauth2 client secret"
}
variable "dex_oauth2_cookie_secret" {
  description = "Dex Oauth2 cookie secret"
}

variable "tenant_key" {
  type        = string
  description = "this is also known as the tenant name or company key"
}

variable "glueops_root_domain" {
  type        = string
  description = "this is the root domain for the glueops platform (e.g. onglueops.rocks, onglueops.com, etc.))"
}

variable "cluster_environment" {
  type        = string
  description = "this is the cluster environment name (e.g. dev, staging, prod, nonprod, uswestprod, etc.))"
}

variable "this_is_development" {
  type        = bool
  description = "Determines whether the cluster is a development cluster or deployed in a customer environment."
}

variable "host_network_enabled" {
  type        = bool
  description = "Determines whether or not to use hostNetwork mode."
}

variable "traefik_enable_internal_lb" {
  type        = bool
  description = "Determines whether or not to enable the internal Traefik load balancer."
}

variable "traefik_enable_public_lb" {
  type        = bool
  description = "Determines whether or not to enable the public Traefik load balancer."
}

variable "nginx_enable_public_lb" {
  type        = bool
  description = "Determines whether or not to enable the public ingress-nginx load balancer."
}

variable "vault_data_storage" {
  type        = string
  description = "Volume of storage requested for each Vault Data PVC, in Gi"
}


variable "nginx_controller_replica_count" {
  type        = string
  description = "Number of replicas for ingress-nginx public LB controller"
}

variable "traefik_internal_lb_deployment_replicas" {
  type        = string
  description = "number of replicas for traefik internal LB"
}

variable "traefik_public_lb_deployment_replicas" {
  type        = string
  description = "number of replicas for traefik public LB"
}


variable "kubeadm_cluster" {
  type        = bool
  description = "Determines whether or not to deploy kubeadm_cluster."
}


data "local_file" "platform_values_template" {
  filename = "${path.module}/values.yaml"
}

variable "admin_github_org_name" {
  description = "Admin GitHub org name"
  default     = "GlueOps"
  type        = string
  nullable    = true
}

variable "tenant_github_org_name" {
  description = "Tenant GitHub org name"
  default     = "glueops-rocks"
  type        = string
  nullable    = true
}

variable "grafana_admin_password" {
  description = "Grafana admin password"
  default     = "supersecret1234"
  type        = string
  nullable    = true
}

variable "github_tenant_app_id" {
  description = "GitHub App ID"
  type        = string
  nullable    = false
}

variable "github_tenant_app_installation_id" {
  description = "GitHub App Installation ID"
  type        = string
  nullable    = false
}

variable "github_tenant_app_b64enc_private_key" {
  description = "GitHub App Private Key, base64 encoded"
  type        = string
  nullable    = false
}

variable "captain_repo_b64encoded_private_deploy_key" {
  description = "Captain repo private deploy key, base64 encoded"
  type        = string
  nullable    = false
}

variable "captain_repo_ssh_clone_url" {
  description = "Captain repo SSH clone URL"
  type        = string
  nullable    = false
}


variable "vault_init_controller_s3_key" {
  description = "Vault Init Controller S3 key path that has the vault creds"
  type        = string
  nullable    = false
}

variable "vault_init_controller_aws_access_key" {
  description = "Vault Init Controller S3 creds"
  type        = string
  nullable    = false
}

variable "vault_init_controller_aws_access_secret" {
  description = "Vault Init Controller S3 creds"
  type        = string
  nullable    = false
}

variable "tenant_s3_multi_region_access_point" {
  description = "S3 multi region access point get used for backups and other configurations"
  type        = string
  nullable    = false
}

# Object storage for the monitoring stack. Each is a YAML document (any indentation) that is normalised with
# indent(4, yamlencode(yamldecode(...))) onto the matching `#placeholder_*_storage: {}` line in values.yaml, so the
# value is validated as YAML here rather than failing later inside the chart.
variable "loki_storage" {
  description = "Loki `storage` block (https://grafana.com/docs/loki/latest/configure/#storage_config) as a YAML string: bucketNames, type: s3, s3: {...}"
  type        = string
  nullable    = false
}

variable "thanos_storage" {
  description = "Thanos object-store config (https://thanos.io/tip/thanos/storage.md/) as a YAML string: type: s3, config: {bucket, endpoint, access_key, secret_key}"
  type        = string
  nullable    = false
}

variable "tempo_storage" {
  description = "Tempo `storage.trace` block (https://grafana.com/docs/tempo/latest/configuration/#storage) as a YAML string: backend: s3, s3: {...}"
  type        = string
  nullable    = false
}

variable "monitoring_resources" {
  description = "CPU and memory per container of the monitoring stack: group > container > cpu_request, cpu_limit, memory_request, memory_limit. Names and defaults: `monitoring_resources` in the values of the glueops-monitoring chart (GlueOps/k8s-monitoring-helm)"
  type        = any
  default     = {}
  nullable    = false
}

locals {
  # Without what is not set: Helm deletes a chart's default when it gets null.
  monitoring_resources = { for group, containers in var.monitoring_resources : group => {
    for name, settings in containers : name => { for k, v in settings : k => v if v != null } if settings != null
  } if containers != null }
}


output "helm_values" {

  value = replace(replace(replace(replace(replace(replace(replace(replace(replace(replace(replace(replace(replace(replace(replace(replace(replace(replace(replace(replace(replace(replace(replace(replace(replace(replace(replace(replace(replace(replace(replace(replace(replace(replace(replace(replace(replace(replace(replace(replace(replace(replace(replace(replace(replace(replace(replace(replace(replace(

    replace(
      data.local_file.platform_values_template.content,
    "placeholder_tenant_key", var.tenant_key),
    "placeholder_captain_repo_b64enc_private_deploy_key", var.captain_repo_b64encoded_private_deploy_key),
    "placeholder_captain_repo_ssh_clone_url", var.captain_repo_ssh_clone_url),
    "placeholder_this_is_development", var.this_is_development),
    "placeholder_enable_host_network", var.host_network_enabled),
    "placeholder_traefik_enable_internal_lb", var.traefik_enable_internal_lb),
    "placeholder_traefik_enable_public_lb", var.traefik_enable_public_lb),
    "placeholder_nginx_enable_public_lb", var.nginx_enable_public_lb),
    "placeholder_vault_data_storage", var.vault_data_storage),
    "placeholder_nginx_controller_replica_count", var.nginx_controller_replica_count),
    "placeholder_traefik_internal_lb_deployment_replicas", var.traefik_internal_lb_deployment_replicas),
    "placeholder_traefik_public_lb_deployment_replicas", var.traefik_public_lb_deployment_replicas),
    "placeholder_enable_kubeadm_cluster", var.kubeadm_cluster),
    "placeholder_cluster_environment", var.cluster_environment),
    "placeholder_glueops_root_domain", var.glueops_root_domain),
    "placeholder_aws_region", var.aws_region),
    "placeholder_vault_aws_access_key", var.vault_aws_access_key),
    "placeholder_vault_aws_secret_key", var.vault_aws_secret_key),
    "placeholder_externaldns_aws_access_key", var.externaldns_aws_access_key),
    "placeholder_externaldns_aws_secret_key", var.externaldns_aws_secret_key),
    "placeholder_tenant_s3_multi_region_access_point", var.tenant_s3_multi_region_access_point),
    "placeholder_certmanager_aws_access_key", var.certmanager_aws_access_key),
    "placeholder_certmanager_aws_secret_key", var.certmanager_aws_secret_key),
    "placeholder_tls_cert_backup_aws_access_key", var.tls_cert_backup_aws_access_key),
    "placeholder_tls_cert_backup_aws_secret_key", var.tls_cert_backup_aws_secret_key),
    "placeholder_tls_cert_restore_aws_access_key", var.tls_cert_restore_aws_access_key),
    "placeholder_tls_cert_restore_aws_secret_key", var.tls_cert_restore_aws_secret_key),
    "placeholder_vault_backup_s3_key_prefix", var.vault_backup_s3_key_prefix),
    "placeholder_tls_cert_backup_s3_key_prefix", var.tls_cert_backup_s3_key_prefix),
    "placeholder_tls_cert_restore_exclude_namespaces", var.tls_cert_restore_exclude_namespaces),
    "#placeholder_loki_storage: {}", indent(4, chomp(yamlencode(yamldecode(var.loki_storage))))),
    "#placeholder_thanos_storage: {}", indent(4, chomp(yamlencode(yamldecode(var.thanos_storage))))),
    "#placeholder_tempo_storage: {}", indent(4, chomp(yamlencode(yamldecode(var.tempo_storage))))),
    "{} #placeholder_monitoring_resources", jsonencode(local.monitoring_resources)),
    "placeholder_dex_github_client_id", var.dex_github_client_id),
    "placeholder_dex_github_client_secret", var.dex_github_client_secret),
    "placeholder_dex_argocd_client_secret", var.dex_argocd_client_secret),
    "placeholder_dex_grafana_client_secret", var.dex_grafana_client_secret),
    "placeholder_dex_vault_client_secret", var.dex_vault_client_secret),
    "placeholder_dex_oauth2_client_secret", var.dex_oauth2_client_secret),
    "placeholder_dex_oauth2_cookie_secret", var.dex_oauth2_cookie_secret),
    "placeholder_admin_github_org_name", var.admin_github_org_name),
    "placeholder_tenant_github_org_name", var.tenant_github_org_name),
    "placeholder_grafana_admin_password", var.grafana_admin_password),
    "placeholder_github_tenant_app_id", var.github_tenant_app_id),
    "placeholder_github_tenant_app_installation_id", var.github_tenant_app_installation_id),
    "placeholder_github_tenant_app_b64enc_private_key", var.github_tenant_app_b64enc_private_key),
    "placeholder_vault_init_controller_s3_key", var.vault_init_controller_s3_key),
    "placeholder_vault_init_controller_aws_access_key", var.vault_init_controller_aws_access_key),
  "placeholder_vault_init_controller_aws_access_secret", var.vault_init_controller_aws_access_secret)

}
