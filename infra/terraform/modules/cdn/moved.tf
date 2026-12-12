# Certificate address migration.
#
# aws_acm_certificate.site used to be `count`-based, so existing state holds it
# at index 0. It is now keyed on var.cert_serial (see the comment above the
# resource in main.tf). Adopting the existing object as serial 1 keeps the
# switch to the keyed form a no-op for any environment still on the default
# serial -- without this, every environment would needlessly re-issue its
# certificate just because the resource address changed. Only a real serial
# bump re-issues.
moved {
  from = aws_acm_certificate.site[0]
  to   = aws_acm_certificate.site["1"]
}

# Origin resources gained count so dev can retire them (count = 0) without
# changing the Route53 record addresses. Prod keeps count = 1; these moves
# adopt the existing objects at [0] and must not recreate them.
moved {
  from = aws_s3_bucket.site
  to   = aws_s3_bucket.site[0]
}

moved {
  from = aws_s3_bucket_public_access_block.site
  to   = aws_s3_bucket_public_access_block.site[0]
}

moved {
  from = aws_s3_bucket_ownership_controls.site
  to   = aws_s3_bucket_ownership_controls.site[0]
}

moved {
  from = aws_s3_bucket_server_side_encryption_configuration.site
  to   = aws_s3_bucket_server_side_encryption_configuration.site[0]
}

moved {
  from = aws_s3_bucket_versioning.site
  to   = aws_s3_bucket_versioning.site[0]
}

moved {
  from = aws_s3_bucket_lifecycle_configuration.site
  to   = aws_s3_bucket_lifecycle_configuration.site[0]
}

moved {
  from = aws_cloudfront_origin_access_control.site
  to   = aws_cloudfront_origin_access_control.site[0]
}

moved {
  from = aws_cloudfront_origin_access_control.chat
  to   = aws_cloudfront_origin_access_control.chat[0]
}

moved {
  from = aws_cloudfront_origin_access_control.contact
  to   = aws_cloudfront_origin_access_control.contact[0]
}

moved {
  from = aws_s3_bucket_policy.site
  to   = aws_s3_bucket_policy.site[0]
}

moved {
  from = aws_cloudfront_cache_policy.html
  to   = aws_cloudfront_cache_policy.html[0]
}

moved {
  from = aws_cloudfront_response_headers_policy.site
  to   = aws_cloudfront_response_headers_policy.site[0]
}

moved {
  from = aws_cloudfront_function.url_rewrite
  to   = aws_cloudfront_function.url_rewrite[0]
}

moved {
  from = aws_cloudfront_distribution.site
  to   = aws_cloudfront_distribution.site[0]
}

moved {
  from = aws_lambda_permission.chat_invoke_url
  to   = aws_lambda_permission.chat_invoke_url[0]
}

moved {
  from = aws_lambda_permission.chat_invoke_function
  to   = aws_lambda_permission.chat_invoke_function[0]
}

moved {
  from = aws_lambda_permission.contact_invoke_url
  to   = aws_lambda_permission.contact_invoke_url[0]
}

moved {
  from = aws_lambda_permission.contact_invoke_function
  to   = aws_lambda_permission.contact_invoke_function[0]
}

moved {
  from = aws_s3_bucket.logs
  to   = aws_s3_bucket.logs[0]
}

moved {
  from = aws_s3_bucket_public_access_block.logs
  to   = aws_s3_bucket_public_access_block.logs[0]
}

moved {
  from = aws_s3_bucket_ownership_controls.logs
  to   = aws_s3_bucket_ownership_controls.logs[0]
}

moved {
  from = aws_s3_bucket_server_side_encryption_configuration.logs
  to   = aws_s3_bucket_server_side_encryption_configuration.logs[0]
}

moved {
  from = aws_s3_bucket_lifecycle_configuration.logs
  to   = aws_s3_bucket_lifecycle_configuration.logs[0]
}

moved {
  from = aws_s3_bucket_policy.logs
  to   = aws_s3_bucket_policy.logs[0]
}

moved {
  from = aws_cloudwatch_log_delivery_source.cf_access
  to   = aws_cloudwatch_log_delivery_source.cf_access[0]
}

moved {
  from = aws_cloudwatch_log_delivery_destination.cf_access_s3
  to   = aws_cloudwatch_log_delivery_destination.cf_access_s3[0]
}

moved {
  from = aws_cloudwatch_log_delivery.cf_access
  to   = aws_cloudwatch_log_delivery.cf_access[0]
}
