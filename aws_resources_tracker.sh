#!/bin/bash
###################
# Script to track the aws resources
# Script version - V1
# Author - Kantharaja T
# Date - 12/09/2025

set -x # debug mode on

set -e # exit script incase of any erors

set -o pipefail # exit incase of if any comands failed in between pipe


# list all aws buckets and write them to file

aws s3 ls >> aws_resource.txt

# list all Ec2 intances and write them to file

aws ec2 describe-instances  | jq '.Reservations[].Instances[].InstanceId' >> aws_resource.txt

# list all IAM users in the account and write them to file

aws iam list-users | jq '.Users[].UserName' >> aws_resource.txt

#list all lambda functions and write them to file

aws lambda list-functions | jq '.Functions[].FunctionName' >> aws_resource.txt

echo "Script is done"
