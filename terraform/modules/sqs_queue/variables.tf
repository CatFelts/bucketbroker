# Suggested inputs:
#
#   name                               string       required
#   kms_key_arn                        string       required
#   fifo                               bool         default false
#   visibility_timeout_seconds         number       default 30. Validate 0–43200.
#   message_retention_seconds          number       default 345600 (4 days). Validate 60–1209600.
#   max_receive_count                  number       default 5
#   kms_data_key_reuse_period_seconds  number       default 300. Validate 60–86400.
#   tags                               map(string)  default {}
variable "name" {
  description = "Name of the messaging queue to create"
  type        = string
  #required, no default

  validation {
    # may only contain upper and lowercase ascii letters, numbers, underscores, and hyphens
    # must end with .fifo for first in first out queues
    # must begin with letter or number
    condition     = can(regex("^[a-zA-Z0-9][a-zA-Z0-9-_]*.fifo$", var.name))
    error_message = "Queue name must contain only alphanumeric characters including underscores and hyphens. The name must start with an alphanumeric character and end with '.fifo'."
  }

  validation {
    # name must be between 1 to 80 characters
    condition     = length(var.name) >= 1 && length(var.name) <= 80
    error_message = "Queue name must be between 1 and 80 characters."
  }
}

variable "kms_key_arn" {
  description = "ARN of the KMS key used to encrypt the messaging queue data"
  type        = string
  #required, no default

  validation {
    condition     = can(regex("^arn:", var.kms_key_arn))
    error_message = "Must be a valid KMS key ARN starting with 'arn:'."
  }
}
