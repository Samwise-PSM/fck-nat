# fck-nat

Welcome to fck-nat. The (f)easible (c)ost (k)onfigurable NAT!

- Overpaying for AWS Managed NAT Gateways? fck-nat.
- Want to use NAT instances and stay up-to-date with the latest security patches? fck-nat.
- Want to reuse your Bastion hosts as a NAT? fck-nat.

Full documentation is available at https://fck-nat.dev

fck-nat offers a ready-to-use ARM and x86 based AMIs built on Amazon Linux 2023 which can support up to 5Gbps burst NAT
traffic on a t4g.nano instance. How does that compare to a Managed NAT Gateway?

Hourly rates:

- Managed NAT Gateway hourly: $0.045
- t4g.nano hourly: $0.0042

Per GB rates:

- Managed NAT Gateway per GB: $0.045
- fck-nat per GB: $0.00

Monthly storage GB rates:

- Managed NAT Gateway: $0.00
- fck-nat using gp3: $0.64
- fck-nat using sc1: $0.12

Sitting idle, fck-nat costs 10% of a Managed NAT Gateway. In practice, the savings are even greater.

_"But what about AWS' NAT Instance AMI?"_

The official AWS supported NAT Instance AMI hasn't been updated since 2018, and is still running Amazon Linux 1, which is
now EOL, and has no ARM support, meaning it can't be deployed on EC2's most cost-effective instance types. fck-nat.

_"When would I want to use a Managed NAT Gateway instead of fck-nat?"_

AWS limits outgoing internet bandwidth on EC2 instances to 5Gbps. This means that the highest bandwidth that fck-nat
can support (while remaining cost-effective) is 5Gbps. This is enough to cover a very broad set of use cases, but if
you need additional bandwidth, you should use Managed NAT Gateway. If AWS were to lift the limit on internet egress
bandwidth from EC2, you could cost-effectively operate fck-nat at speeds up to 25Gbps, but you wouldn't need Managed
NAT Gateway then would you? fck-nat.

[Read more about EC2 bandwidth limits here](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-instance-network-bandwidth.html)

Additionally, if you have an allergy to non-managed services, fck-nat may not be for you. Although fck-nat supports a
high-availability mode, it is not completely immune to outages (albeit very rare). If your workload requires five 9s of
uptime, then Managed NAT Gateway is likely a better option for you.

## Rebuilding for Samwise

This fork builds the `samwise-fck-nat-*` AMI (Amazon Linux 2023, arm64) in the Samwise production account. The image is
copied to us-west-2 and shared with the staging account, and stays private.

To run a build:

1. Open Actions -> `Samwise AMI Build` -> Run workflow. Set `min_kernel` to the minimum fixed kernel from the relevant
   Amazon Linux advisory.
2. Approve the run in the `ami-build` environment. The workflow assumes `AWS_BUILD_ROLE_ARN` via GitHub OIDC and runs
   `make samwise-arm64` (Packer).
3. The job summary lists the kernel version and the newest `samwise-fck-nat-*` image IDs in us-east-1 and us-west-2.
   Copy the IDs into `natAmi` in the Samwise repo (`sst.config.ts`): us-east-1 for PROD, STAGING and previews, us-west-2
   for RECOVERY.
