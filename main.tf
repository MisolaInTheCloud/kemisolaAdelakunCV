terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

resource "aws_s3_bucket" "cv_bucket" {
  bucket = var.bucket_name
  tags   = var.common_tags
}


resource "aws_s3_bucket_public_access_block" "cv_bucket" {
  bucket = aws_s3_bucket.cv_bucket.id

  block_public_acls       = true
  block_public_policy     = false 
  ignore_public_acls      = true
  restrict_public_buckets = true
}


resource "aws_s3_bucket_website_configuration" "website" {
  bucket = aws_s3_bucket.cv_bucket.id

  index_document {
    suffix = "index.html"
  }

  error_document {
    key = "error.html"
  }
}


resource "aws_cloudfront_origin_access_control" "cv_oac" {
  name                              = "CV Bucket OAC"
  description                       = "Access Control for S3 Bucket"
  origin_access_control_origin_type = "s3"
  signing_behavior                  = "always"
  signing_protocol                  = "sigv4"
}


resource "aws_cloudfront_distribution" "s3_distribution" {
  origin {
    domain_name              = aws_s3_bucket.cv_bucket.bucket_regional_domain_name
    origin_id                = "S3Origin"
    origin_access_control_id = aws_cloudfront_origin_access_control.cv_oac.id
  }

  enabled             = true
  is_ipv6_enabled     = true
  comment             = "CV distribution"
  default_root_object = "index.html"

  price_class = "PriceClass_100"

  default_cache_behavior {
    allowed_methods  = ["GET", "HEAD", "OPTIONS"]
    cached_methods   = ["GET", "HEAD"]
    target_origin_id = "S3Origin"

    forwarded_values {
      query_string = false
      cookies {
        forward = "none"
      }
    }

    viewer_protocol_policy = "redirect-to-https"
    min_ttl                = 0
    default_ttl            = 3600
    max_ttl                = 86400
  }

  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }

  viewer_certificate {
    cloudfront_default_certificate = true
  }

  tags = var.common_tags
}


data "aws_iam_policy_document" "allow_cloudfront_read" {
  statement {
    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }
    actions = [
      "s3:GetObject",
    ]
    resources = [
      "${aws_s3_bucket.cv_bucket.arn}/*",
    ]
    condition {
      test     = "StringEquals"
      variable = "AWS:SourceArn"
      values   = [aws_cloudfront_distribution.s3_distribution.arn]
    }
  }
}


resource "aws_s3_bucket_policy" "allow_cloudfront_read" {

  depends_on = [aws_s3_bucket_public_access_block.cv_bucket]
  bucket     = aws_s3_bucket.cv_bucket.id
  policy     = data.aws_iam_policy_document.allow_cloudfront_read.json
}


resource "aws_s3_object" "index" {
  bucket       = aws_s3_bucket.cv_bucket.id
  key          = "index.html"
  source       = "index.html"
  content_type = "text/html"
  etag         = filemd5("index.html")
}

resource "aws_s3_object" "styles" {
  bucket       = aws_s3_bucket.cv_bucket.id
  key          = "styles.css"
  source       = "styles.css"
  content_type = "text/css"
  etag         = filemd5("styles.css")
}


resource "aws_s3_object" "profile_pic" {
  bucket       = aws_s3_bucket.cv_bucket.id
  key          = "profile.jpg"
  source       = "profile.jpg"
  content_type = "image/jpeg"
  etag         = filemd5("profile.jpg")
}