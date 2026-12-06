output "sovereign_kms_key_arn" {
  description = "ARN of the rotating KMS CMK enforcing MENA data residency encryption."
  value       = aws_kms_key.sovereign_data_key.arn
}

output "audit_bucket_id" {
  description = "Private encrypted S3 bucket storing compliance and clinical audit logs."
  value       = aws_s3_bucket.immutable_audit_trail.id
}
