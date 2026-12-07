# sqs_queue

KMS-encrypted SQS queue with a dead-letter queue. This is the "queue" storage type.

The build instructions and checklist are in the header of [main.tf](main.tf).

## Usage

```hcl
module "queue" {
  source = "../../modules/sqs_queue"

  name        = "acme-events"
  kms_key_arn = module.kms.key_arn
  tags        = local.tags
}
```

## Reading

- [SQS dead-letter queues](https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-dead-letter-queues.html)
- [SQS encryption at rest](https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-server-side-encryption.html)

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.10 |
| <a name="requirement_aws"></a> [aws](#requirement\_aws) | >= 6.0 |

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_aws"></a> [aws](#provider\_aws) | 6.73.0 |

## Modules

No modules.

## Resources

| Name | Type |
| ---- | ---- |
| [aws_sqs_queue.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/sqs_queue) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_kms_key_arn"></a> [kms\_key\_arn](#input\_kms\_key\_arn) | ARN of the KMS key used to encrypt the messaging queue data | `string` | n/a | yes |
| <a name="input_name"></a> [name](#input\_name) | Name of the messaging queue to create | `string` | n/a | yes |

## Outputs

No outputs.
<!-- END_TF_DOCS -->
