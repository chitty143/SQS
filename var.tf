variable "aws_region" {
  type    = string
  #default = "ap-south-2"
}

variable "sqs_queue_name" {
  description = "Name of the SQS queue"
  type        = string
  #default     = "my-sqs-queue"
}

variable "visibility_timeout_seconds" {
  description = "Visibility timeout for messages (in seconds)"
  type        = number
  default     = 30
}

variable "message_retention_seconds" {
  description = "How long to retain messages (in seconds)"
  type        = number
  default     = 86400
}

variable "delay_seconds" {
  description = "Delay for message delivery (in seconds)"
  type        = number
  default     = 0
}

variable "max_message_size" {
  description = "Maximum message size (in bytes)"
  type        = number
  default     = 262144
}

variable "receive_wait_time_seconds" {
  description = "Wait time for long polling (in seconds)"
  type        = number
  default     = 20
}

variable "kms_master_key_id" {
  description = "KMS key ARN for encryption"
  type        = string
  default     = null
}

variable "enable_dlq" {
  description = "Whether to create a Dead Letter Queue"
  type        = bool
  default     = true
}

variable "max_receive_count" {
  description = "Max number of receives before moving to DLQ"
  type        = number
  default     = 5
}

variable "sqs_tags" {
  description = "Tags to apply to the SQS queue"
  type        = map(string)
  default = {
    Environment = "dev"
    Owner       = "team"
  }
}
