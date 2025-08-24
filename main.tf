
module "networking" {
  source = "./networking"

  vpc_cidr                = var.vpc_cidr
  vpc_name                = var.vpc_name
  public-subnet-1_cidr    = var.public-subnet-1_cidr
  public-subnet-2_cidr    = var.public-subnet-2_cidr
  private-subnet-1_cidr   = var.private-subnet-1_cidr
  private-subnet-2_cidr   = var.private-subnet-2_cidr
  public-AZ               = var.public-AZ
  private-AZ              = var.private-AZ
}

module "ALB" {
  source = "./ALB"

  vpc_id = module.networking.vpc_id
  vpc_name = var.vpc_name
  instance_type = var.instance_type
  public-subnet-1_id = module.networking.public-subnet-1_id
  public-subnet-2_id = module.networking.public-subnet-2_id
  private-subnet-1_id = module.networking.private-subnet-1_id
  private-subnet-2_id = module.networking.private-subnet-2_id

}