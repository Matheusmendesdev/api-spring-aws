output "ecr_repository_url" {
  value = module.ecr.repository_url
}

output "github_actions_access_key_id" {
  value     = module.iam.github_actions_access_key_id
  sensitive = true
}

output "github_actions_secret_access_key" {
  value     = module.iam.github_actions_secret_access_key
  sensitive = true
}
