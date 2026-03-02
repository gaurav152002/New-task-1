region              = "eu-north-1"
vpc_cidr            = "10.10.0.0/16"
public_subnet_cidr  = "10.10.1.0/24"
az                  = "eu-north-1a"

# Larger instance for production
instance_type       = "t3.medium"

key_name            = "prod-key"