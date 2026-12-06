variable "environment" {
  type        = string
  description = "Deployment environment label (e.g., prod-ksa, prod-uae)."
  default     = "prod-mena"
}

variable "aws_region" {
  type        = string
  description = "Sovereign Middle East AWS region (me-central-1 UAE or me-south-1 Bahrain)."
  default     = "me-central-1"

  validation {
    condition     = contains(["me-central-1", "me-south-1"], var.aws_region)
    error_message = "aws_region must be a Middle East sovereign region (me-central-1 or me-south-1)."
  }
}

variable "compliance_frameworks" {
  type        = list(string)
  description = "Active regulatory regimes tagged across all sovereign resources."
  default     = ["SDAIA-PDPL", "UAE-Law-45", "HIPAA", "ZATCA-Phase2"]
}

variable "kms_deletion_window_days" {
  type        = number
  description = "KMS customer-managed key deletion waiting period (7..30 days)."
  default     = 30
}
