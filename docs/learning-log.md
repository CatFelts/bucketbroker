# Learning log

One short entry per session. Entries about what broke and how you figured it out make the best interview stories.

## Template

### YYYY-MM-DD: <topic>
- **Goal:**
- **Did:**
- **Broke / surprised me:**
- **Learned:**
- **Next:**

---

<!-- newest entries at the top -->

### 2026-12-2: Finishing S3 Bucket Module
- **Goal:** Wrap up the s3 bucket module
- **Did:** implement bucket policy to reject any non secure requests, and tested s3 blob storage with terraform apply, then added some objects, removed some objects, cross referenced encryption keys, etc.
- **Broke/surprised me:** if something is being created by terraform and is taking a while, there is a 'still creating... [XXmXXs elapsed]' status line. i hadnt seen that before, since only running a terraform apply with only the kms key module thus far. nice to see terraform has some waiting loop and gives updated waiting status to the user.
- **Learned:** buckets can only have 1 defined policy. if there are multiple bucket policies defined by terraform w different names for the same bucket, there maybe unexpected results. how exciting, i love surprises! XD this is because policies are applied to the bucket using the PutBucketPolicy API, which silently overrides any previously applied policy. you can also use &{...} instead of ${...} for aws interpolation rather than terraform interpolation, since they both use the ${...} style notation. validated the bucket created used my aws kms key also created using 'lstk aws kms list-aliases'. uploaded an object, verified it was there with 's3api list-objects --bucket <name>' and 's3api list-object-versions --bucket <name>', then uploaded the object again to see the new version, verifying that object versioning is properly enabled.
- **Next:** sqs_queue module !

### 2026-11-17: Starting S3 Bucket Module
- **Goal:** write the s3 bucket module variables, create an s3 bucket, and learn best security practices
- **Did:** read through the aws docs on s3 buckets and keys
- **Broke/surprised me:** the bucket configurations are mostly managed through several smaller resources, rather than once all encompassing bucket resource. this keeps the createbucket api a bit more lightweight and easier to understand.
- **Learned:** using s3 bucket keys can reduce the aws kms cost by up to 99%! that's a crazy cost reduction!
- **Next:** now that i have the basic s3 bucket creation defined, i can move onto the bucket configurations.

### 2026-11-13: KMS Module (Happy Friday the 13th!)
- **Goal:** write the terraform kms module
- **Did:** learned about aws kms keys and the 3 varieties that are available: Customer managed keys, aws managed keys, and aws owned keys. The differences are mainly the amount of control the user has over the key lifecycle, with customer managed keys having the most control. Today was also my first time running some terraform commands! I'm learning the terraform basics, and starting to grasp the terraform concepts of resources, modules, and outputs. I successfully created a kms key and alias in my localstack instance (running via docker) using a combination of terraform plan and apply. i then used tarraform destroy to destroy the alias and the key. the alias is destroyed immediately, but the key now has a keystate of 'pendingdeletion'. this is because when the key was created, the deletion_window_in_days was set to 7. durign this window, the key can be recovered. but after this window, the key is permanently deleted, and any data encrypted with the key will be nonrecoverable.
- **Broke/ surprised me:** since this is my first time using terraform, it took me a while to get it so all terraform i was writing was valid, but while fumbling around, i saw that when i wrote the descriptions for the variables, i ended up seeing my own error message thrown back at me at one point. that was pretty cool! as i use terraform more, i'm sure i'll start to understand it more, practice makes better and all, but i'm happy to see how its working on the very first day of using it.
- **Learned:** the terraform registry is massive, and im sure no one knows everything. but the registry is a good resource to look to when figuring something out.
- **Next:** s3_bucket module!
