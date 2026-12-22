# Prathee Terraform VPC Lab

Creates one VPC, one public and one private subnet, one Internet Gateway, two custom route tables, one public NAT Gateway with Elastic IP, and two Amazon Linux 2023 EC2 instances (one public and one private).

## Network
- VPC: `10.0.0.0/16`
- Public subnet: `10.0.1.0/24`, route `0.0.0.0/0` to Internet Gateway
- Private subnet: `10.0.2.0/24`, route `0.0.0.0/0` to NAT Gateway
- NAT Gateway is deployed **in the public subnet** and serves outbound access for the private subnet.
- Two EC2 instances: `t3.micro` each, one per subnet.
- Region: `us-west-1` (Northern California), configurable in `variables.tf`.

## Key pair
Create an EC2 key pair named `terraform-key` in the `us-west-1` region before applying. In AWS Console: EC2 > Key Pairs > Create key pair, choose RSA and `.pem`, then securely download the private key. Terraform references the existing key pair through `var.key_pair_name`; **do not upload the `.pem` file to GitHub**. The security group has no inbound SSH access by design, so use Session Manager, or explicitly configure a restricted SSH rule if needed.

## Prerequisites
- Terraform installed, Git installed, and AWS credentials via an EC2 IAM role or other supported AWS credential method.
- IAM permissions to manage EC2, VPC, Elastic IP, NAT Gateway, route tables, security groups, IAM roles/profiles, and to attach the SSM policy.
- Sufficient VPC, Elastic IP and EC2 quotas in the account.

## Deploy
```bash
git clone https://github.com/Pratheeksha20/Prathee_vpc.git
cd Prathee_vpc
terraform init
terraform fmt -check
terraform validate
terraform plan
terraform apply
```
The clone URL above is for your existing repository. Upload these files to its root before cloning, or use your actual repository URL.

## Access
Both instances use an IAM instance profile with `AmazonSSMManagedInstanceCore`. They have no inbound security-group rules. Use AWS Systems Manager Session Manager if your IAM identity has permission to start sessions. The public instance reaches SSM endpoints via the Internet Gateway; the private instance uses the NAT Gateway. Wait for the instances to register as managed nodes.

## Cleanup
```bash
terraform destroy
```

## Important
- NAT Gateway, Elastic IP/public IPv4, and EC2 instances incur charges. Destroy the lab promptly.
- Terraform state is local by default. Do not commit state or credentials. For shared/team use, configure a secure remote backend with locking before collaborating.
- This is a single-NAT-Gateway learning architecture, not a highly available production design.
- Terraform also creates one security group, one IAM role, one IAM policy attachment, one IAM instance profile, and subnet/route-table associations.
