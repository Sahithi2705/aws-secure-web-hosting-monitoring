Phase 4 – Monitoring and Alerting with Amazon CloudWatch

Objective

Implement centralized monitoring, logging, and alerting for the PixelFrame web hosting platform using Amazon CloudWatch.

AWS Services Used

Amazon CloudWatch

CloudWatch Metrics

CloudWatch Dashboards

CloudWatch Logs

CloudWatch Alarms

Amazon SNS

CloudWatch Agent

Implementation

1. EC2 Monitoring

Configured CloudWatch monitoring for the EC2 web server.

Monitored metrics include:

CPU Utilization

Network In

Network Out

EBS Read Bytes

EBS Write Bytes

2. CloudWatch Agent Configuration

Installed the Amazon CloudWatch Agent on the EC2 instance.

Configured custom metrics under the namespace PixelFrame/EC2:

mem_used_percent – monitors memory utilization.

disk_used_percent – monitors disk utilization.

3. Centralized Log Monitoring

Configured Apache web server log collection using the CloudWatch Agent.

Log groups:

/pixelframe/ec2/apache/access

/pixelframe/ec2/apache/error

The access logs record incoming HTTP requests, while error logs help identify web server issues.

4. CloudWatch Dashboard

Created a dashboard named PixelFrame-Monitoring-Dashboard.

The dashboard provides a centralized view of EC2 performance metrics and custom memory and disk utilization metrics.

5. CloudWatch Alarm and SNS Notifications

Created a CloudWatch alarm named PixelFrame-High-CPU-Alarm.

Configuration:

Metric: CPUUtilization

Namespace: AWS/EC2

Threshold: Greater than 70%

Evaluation: 1 datapoint within 1 minute

Notification: SNS topic PixelFrame-CPU-Alerts

The alarm monitors CPU utilization and sends an SNS notification when the configured threshold is breached.

Security and Monitoring Practices

Used an EC2 IAM role to authorize CloudWatch Agent access.

Avoided storing AWS access keys on the EC2 instance.

Centralized Apache access and error logs.

Configured an alarm for high CPU utilization.

Used a dashboard for monitoring infrastructure health.

Outcome

Successfully implemented centralized monitoring, custom resource metrics, Apache log collection, a CloudWatch dashboard, and SNS-based CPU alert notifications.

Screenshots

Implementation screenshots are available in the Screenshots folder.