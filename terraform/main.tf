module "vpc" {
  source = "./modules/vpc"
}

module "ecr" {
  source = "./modules/ecr"
}

module "iam" {
  source = "./modules/iam"
}

module "ecs" {
  source = "./modules/ecs"

  ecr_repository_url = module.ecr.repository_url
  execution_role_arn = module.iam.ecs_execution_role_arn
  subnet_ids         = module.vpc.public_subnets
  security_group_id  = module.vpc.ecs_security_group_id
}
