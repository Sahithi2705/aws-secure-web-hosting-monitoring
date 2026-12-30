# Phase 2 – Secure Object Storage Using Amazon S3

## Objective

Create a secure and durable object storage solution for PixelFrame Pvt Ltd using Amazon S3. Configure access protection, object versioning, and lifecycle management to support reliable media storage.

## AWS Configuration

| Configuration | Value |
|---|---|
| AWS Service | Amazon S3 |
| AWS Region | Asia Pacific (Mumbai) |
| Bucket Name | `[Enter your S3 bucket name]` |
| Block Public Access | Enabled |
| Bucket Versioning | Enabled |
| Lifecycle Rule | Transition after 90 days |

## Implementation Steps

### 1. Create an S3 Bucket

- Opened the Amazon S3 console.
- Created an S3 bucket for PixelFrame media storage.
- Selected the Mumbai (`ap-south-1`) region.
- Configured the bucket with appropriate security settings.

### 2. Configure Block Public Access

- Enabled all Block Public Access settings.
- Prevented unauthorized public access to stored objects.
- Kept the bucket private.

### 3. Enable Bucket Versioning

- Enabled versioning for the S3 bucket.
- Versioning maintains multiple versions of an object when it is modified or uploaded again.
- This helps recover previous versions and protects against accidental overwrites.

### 4. Configure Lifecycle Management

Created an S3 Lifecycle rule to manage stored objects.

- Configured the lifecycle rule to transition eligible objects after 90 days.
- Lifecycle management helps optimize storage costs by moving objects to a more suitable storage class.

### 5. Upload and Verify Objects

- Uploaded a test media file to the S3 bucket.
- Verified that the uploaded object appeared successfully.
- Tested object retrieval/download.

## Screenshots

The `Screenshots` folder contains the following implementation evidence:

| Screenshot | Description |
|---|---|
| `s3-upload-success.png` | Successful object upload |
| `object-version.png` | S3 object versioning configuration |
| `lifecycle_rule.png` | Lifecycle rule configuration |

## Security Measures

- Block Public Access enabled.
- Bucket versioning enabled for object recovery.
- Private object storage configuration.
- Lifecycle management configured to optimize storage usage.

## Outcome

Successfully configured an Amazon S3 bucket for secure media storage with public access protection, object versioning, and lifecycle management.

## Concepts Learned

- Amazon S3 bucket creation and configuration.
- Object storage and durability.
- S3 Block Public Access.
- S3 bucket versioning.
- S3 lifecycle management.
- Object upload and retrieval.
- Cloud storage security and cost optimization.