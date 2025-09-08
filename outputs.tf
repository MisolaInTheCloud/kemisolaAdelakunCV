
output "website_url" {
  description = "URL of the S3 static website (for testing)"
  value       = aws_s3_bucket_website_configuration.website.website_endpoint
}


output "cloudfront_url" {
  description = "URL of the CloudFront distribution (your production URL)"
  value       = "https://${aws_cloudfront_distribution.s3_distribution.domain_name}"
}


output "s3_bucket_name" {
  description = "misola-inthe-cloud-cv" 
  value       = aws_s3_bucket.cv_bucket.id
}