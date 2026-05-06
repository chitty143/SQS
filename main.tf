################ Main SQS Queue#################
resource "aws_sqs_queue" "main" {
  name                       = var.sqs_queue_name
  visibility_timeout_seconds = var.visibility_timeout_seconds
  message_retention_seconds  = var.message_retention_seconds
  delay_seconds              = var.delay_seconds
  max_message_size           = var.max_message_size
  receive_wait_time_seconds  = var.receive_wait_time_seconds
  kms_master_key_id          = var.kms_master_key_id
  tags                       = var.sqs_tags
}

####################### Dead Letter Queue####################
resource "aws_sqs_queue" "dlq" {
  count = var.enable_dlq ? 1 : 0
  name  = "${var.sqs_queue_name}-dlq"
  tags  = var.sqs_tags
}

#################### Redrive Policy (attach DLQ if enabled)##########
resource "aws_sqs_queue_redrive_policy" "redrive" {
  count     = var.enable_dlq ? 1 : 0
  queue_url = aws_sqs_queue.main.id

  redrive_policy = jsonencode({
    deadLetterTargetArn = aws_sqs_queue.dlq[0].arn
    maxReceiveCount     = var.max_receive_count
  })
}
