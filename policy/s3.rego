package main

deny[msg] {
  resource := input.resource.aws_s3_bucket[name]
  not resource.tags.CostCenter
  msg = sprintf("S3 bucket '%v' must have a 'CostCenter' tag", [name])
}
