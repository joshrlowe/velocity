output "site_bucket_name" {
  value = try(aws_s3_bucket.site[0].bucket, null)
}

output "site_bucket_arn" {
  value = try(aws_s3_bucket.site[0].arn, null)
}

output "distribution_id" {
  value = try(aws_cloudfront_distribution.site[0].id, null)
}

output "distribution_arn" {
  value = try(aws_cloudfront_distribution.site[0].arn, null)
}

output "distribution_domain_name" {
  description = "dxxxx.cloudfront.net — smoke-test target before DNS delegation"
  value       = try(aws_cloudfront_distribution.site[0].domain_name, null)
}

output "logs_bucket_name" {
  description = "S3 bucket holding CloudFront standard (v2) access logs"
  value       = try(aws_s3_bucket.logs[0].bucket, null)
}
