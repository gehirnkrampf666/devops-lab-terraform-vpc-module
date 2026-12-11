# Submission

Fork URL: <!-- paste the URL of your fork here -->

## Files to commit

- [ ] `terraform/` with your root module and `modules/network/`

## Questions

Answer in your own words. Where a question asks for output, paste it in a code block.

### Q1. Paste the plan for adding the `qa` environment. How many resources, which addresses? Then paste the plan for removing it again. Why is `for_each` over a map safer than `count` for this?




  # module.network["qa"].aws_vpc.this will be created
  + resource "aws_vpc" "this" {
      + arn                                  = (known after apply)
      + cidr_block                           = "10.30.0.0/16"
      + default_network_acl_id               = (known after apply)
      + default_route_table_id               = (known after apply)
      + default_security_group_id            = (known after apply)
      + dhcp_options_id                      = (known after apply)
      + enable_dns_hostnames                 = true
      + enable_dns_support                   = true
      + enable_network_address_usage_metrics = (known after apply)
      + id                                   = (known after apply)
      + instance_tenancy                     = "default"
      + ipv6_association_id                  = (known after apply)
      + ipv6_cidr_block                      = (known after apply)
      + ipv6_cidr_block_network_border_group = (known after apply)
      + main_route_table_id                  = (known after apply)
      + network_firewall_association         = (known after apply)
      + owner_id                             = (known after apply)
      + region                               = "us-east-1"
      + tags                                 = {
          + "Environment" = "qa"
          + "Name"        = "qa"
        }
      + tags_all                             = {
          + "Environment" = "qa"
          + "Name"        = "qa"
          + "lab"         = "terraform-vpc-module"
          + "student"     = "daniel"
        }
    }

Plan: 9 to add, 0 to change, 0 to destroy.

Changes to Outputs:
  ~ vpc_ids = {
      + qa      = (known after apply)
        # (2 unchanged attributes hidden)
    }


foreach uses the key to reference the resource
when we iterate over a list and remove items of said list while iterating it, thats going to create problems


<!-- replace this line with your answer -->

### Q2. You first wrote `count` for the subnets and then removed the first availability zone. What did the plan want to do to the other subnets, and why? How does `for_each` avoid it?




**Your answer:**
removing the item at [0] means [1] becomes [0]. [1] is empty now


### Q3. Paste the output of `./verify.sh`. It must end with **ALL CHECKS PASSED**.

**Your answer:**

daniel@thinkpad:~/lab1/devops-lab-terraform-vpc-module$ ./verify.sh
== The module ==
PASS  terraform/modules/network has main.tf, variables.tf and outputs.tf
PASS  variable name has a type and a description
PASS  variable cidr has a type and a description
PASS  variable az_count has a type and a description
PASS  variable enable_nat has a type and a description
PASS  validation blocks on name, cidr and az_count (at least 3)
PASS  enable_nat defaults to false
PASS  subnets use for_each (not count) and cidrsubnet()
PASS  the NAT gateway is conditional (count = var.enable_nat ...)
PASS  outputs: vpc_id, public_subnet_ids and private_subnet_ids
== The root configuration ==
PASS  the module is called once, with for_each over var.environments
PASS  terraform fmt -check is clean
PASS  terraform validate passes
PASS  a CIDR outside /16-/20 is rejected by your validation (try /8)
PASS  no state file, .terraform/ or tfvars committed
PASS  no AWS keys in the repository
== The networks in AWS ==
Your handle (from your IAM user name): daniel
PASS  exactly two VPCs, for dev and staging (qa was added and removed again)
PASS  dev is 10.10.0.0/16 and staging is 10.20.0.0/16
PASS  dev: 2 public and 2 private subnets in 2 availability zones, all /24 inside the VPC
PASS  dev: the public subnets route to the internet gateway, the private ones do not
PASS  staging: 2 public and 2 private subnets in 2 availability zones, all /24 inside the VPC
PASS  staging: the public subnets route to the internet gateway, the private ones do not
PASS  no NAT Gateway exists (enable_nat is off)
== Terraform state ==
PASS  the state tracks both environments, and only those
PASS  terraform plan finds nothing to change

ALL CHECKS PASSED (25/25)

### Q4. **Tear down.** Paste the output of `./verify-teardown.sh`. It must end with **TEARDOWN VERIFIED**.

**Your answer:**
daniel@thinkpad:~/lab1/devops-lab-terraform-vpc-module$ ./verify-teardown.sh
Checking account 686699774218, region us-east-1
Your handle: daniel
PASS  no VPC tagged lab=terraform-vpc-module and student=daniel
PASS  no NAT Gateway tagged lab=terraform-vpc-module and student=daniel (they bill every hour)
PASS  no Elastic IP tagged lab=terraform-vpc-module and student=daniel
PASS  no internet gateway tagged lab=terraform-vpc-module and student=daniel
PASS  no subnet tagged lab=terraform-vpc-module and student=daniel
PASS  no state file left in terraform/

TEARDOWN VERIFIED (6/6) in account 686699774218
<!-- replace this line with your answer -->
