module "eks" {
  #import the module template
  source  = "terraform-aws-modules/eks/aws"
  version = "~> 21.0"

  # cluster info (control plane)
  name               = local.name
  kubernetes_version = "1.33"

  endpoint_public_access = true

  enable_cluster_creator_admin_permissions = true

  vpc_id     = module.vpc.vpc_id
  subnet_ids = module.vpc.private_subnets

  addons = {
    coredns                = {}
    eks-pod-identity-agent = {
      before_compute = true
    }
    kube-proxy             = {}
    vpc-cni                = {
      before_compute = true
    }
  }

  # control plane network
  control_plane_subnet_ids = module.vpc.intra_subnets

  # managing nodes in the cluster
   eks_managed_node_groups = {
    uzair-cluster-ng = {
      instance_types = ["t2.medium"]

      min_size     = 2
      max_size     = 3
      desired_size = 2

      capacity_type = "SPOT"
    }
  }

  tags = {
    Environment = local.env
    Terraform   = "true"
  }
}
