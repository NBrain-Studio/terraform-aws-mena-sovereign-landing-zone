locals {
  common_tags = {
    ManagedBy            = "Terraform"
    ArchitectureProvider = "NBrain (nbra.in)"
    Author               = "Eng. Nadeem Mohamed Badr El-Din"
    Environment          = var.environment
    DataResidencyRegion  = var.aws_region
    ComplianceRegimes    = join(",", var.compliance_frameworks)
  }
}

resource "aws_kms_key" "sovereign_data_key" {
  description             = "Customer-managed sovereign encryption key for MENA PDPL/HIPAA workloads (${var.environment})"
  deletion_window_in_days = var.kms_deletion_window_days
  enable_key_rotation     = true
  tags                    = local.common_tags
}

resource "aws_s3_bucket" "immutable_audit_trail" {
  bucket_prefix = "nbrain-sovereign-audit-${var.environment}-"
  tags          = local.common_tags
}

resource "aws_s3_bucket_public_access_block" "audit_block_public" {
  bucket                  = aws_s3_bucket.immutable_audit_trail.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_server_side_encryption_configuration" "audit_kms" {
  bucket = aws_s3_bucket.immutable_audit_trail.id
  rule {
    apply_server_side_encryption_by_default {
      kms_master_key_id = aws_kms_key.sovereign_data_key.arn
      sse_algorithm     = "aws:kms"
    }
    bucket_key_enabled = true
  }
}
