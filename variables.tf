variable "aws_region" {
  description = "AWS region to deploy resources"
  type        = string
  default     = "us-east-1" 
}

variable "bucket_name" {
  description = "Name of the S3 bucket. Must be globally unique."
  type        = string
  default     = "misola-inthe-cloud-cv" 
}

variable "common_tags" {
  description = "Common tags to apply to all resources"
  type        = map(string)
  default = {
    Project   = "MyCV"
    ManagedBy = "Terraform"
  }
}