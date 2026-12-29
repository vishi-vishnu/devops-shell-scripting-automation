#!/bin/bash
#

#Author: Vishnu
#Date: 25-december-2026
#
#Version: V1
#
#This script will report the AWS Usage
#######
set -x
#aws ec2 describe-instances | jq '.Reservations[].Instances[].InstanceId'
# AWS S3
# AWS EC2
# AWS Lamda
# AWS IAM Users
#
# List s3 buckets
echo "Print List of s3 buckets"
aws s3 ls

#list EC2 instances
echo "Print List of EC2 instances"
aws ec2 describe-instances | jq '.Reservations[].Instances[].InstanceId'

#list AWS lamda functions
echo "Print lsit of lamda functions"
aws lambda list-functions

#list IAM users
echo "Print lsit of IAM users"
aws iam list-users
