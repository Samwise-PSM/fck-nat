prefix      = "samwise-fck-nat"
region      = "us-east-1"
ami_regions = ["us-west-2"]
ami_users   = ["335965711846"]

# Production has no default VPC in us-east-1; build in the Samwise VPC public subnet.
vpc_filter = {
  filters = {
    "tag:Name" = "samwise-psm-production-SamwiseVPC VPC"
  }
}
subnet_filter = {
  filters = {
    "tag:Name" = "samwise-psm-production-SamwiseVPCPublicSubnet1"
  }
  most_free = false
  random    = false
}
