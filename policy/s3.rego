package main

import rego.v1

deny contains msg if {
  some name
  resource := input.resource.aws_s3_bucket[name]
  not resource.tags.CostCenter
  msg := sprintf("S3 bucket '%v' must have a 'CostCenter' tag", [name])
}
