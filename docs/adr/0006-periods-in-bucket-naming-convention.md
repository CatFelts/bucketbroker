# 2. Bucket naming convention

- Status: Accepted
- Date: 2026-12-2

## Context
I originally allowed alphanumeric chars as well as hyphens and periods in the bucket name variable (/terraform/modules/s3_bucket/variables.tf), because periods are technically allowed in bucket names. however, a period in a bucket name could break virtual hosted style https certificate matching.

the modern default for s3 urls is 'https://<bucket>.s3.<region>.amazonaws.com/<key>' (as opposed to the legacy path style 'https://s3.<region>.amazonaws.com/<bucket>/<key>'). s3 uses a wildcard certificate '*.s3.<region>.amazonaws.com', so for the modern defaul virtual hosted style url for a bucket name 'my.app.blob' would end up with a url 'my.app.blob.s3.us-west-2.amazonaws.com', which wouldnt match the wildcard cert, and the client would get an error.

## Decision
- remove '.'s from the allowed characters in the bucket naming convention
- the regex i am using (disallowing periods in the bucket name) is actually stricter than the aws allowed bucket names, which is on purpose

## Consequences
- https works with virtual hosted style urls, so clients or sdks dont need complicated workarounds
- you cant used any dotted domain style names like 'www.example.com' for static web hosting. that is a limitation of this platform.
