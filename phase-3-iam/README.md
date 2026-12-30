# Phase 3 – Identity and Access Management (IAM)

## Objective
Implement secure access management for the PixelFrame web hosting platform using AWS IAM. This phase follows the principle of least privilege by assigning only the permissions required by each user and service.

## AWS Services Used
- AWS Identity and Access Management (IAM)
- IAM Users
- IAM Groups
- IAM Roles
- AWS Managed Policies

## Implementation

### 1. IAM User Creation
Created an IAM user to represent an individual identity that can access AWS resources according to assigned permissions.

### 2. IAM Group and Permissions
Created an IAM group and attached the `AmazonS3ReadOnlyAccess` managed policy.

Added the IAM user to this group so that the user inherits the group's permissions.

### 3. EC2 IAM Role
Created an IAM role named `PixelFrame-EC2-S3-Role` for the EC2 web server.

Attached the required permissions, including:
- `CloudWatchAgentServerPolicy`
- S3 permissions required by the EC2 application

The role allows the EC2 instance to access authorized AWS services without storing long-term access keys on the server.

## Security Practices
- Followed the principle of least privilege.
- Used IAM groups to manage user permissions.
- Used an IAM role for EC2 service access.
- Avoided embedding AWS credentials in application code.
- Kept private keys and access credentials out of the GitHub repository.

## Screenshots
Implementation screenshots are stored in the `Screenshots` folder.

## Outcome
Successfully configured IAM users, groups, policies, and an EC2 IAM role to establish controlled and secure access to AWS resources.