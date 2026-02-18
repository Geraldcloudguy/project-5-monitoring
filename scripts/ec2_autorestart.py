import boto3

# Create EC2 client
ec2 = boto3.client('ec2', region_name='us-east-1')

# Replace with your EC2 instance ID
INSTANCE_ID = 'i-0bb2f1848745ee590'

def check_instance():
    response = ec2.describe_instance_status(InstanceIds=[INSTANCE_ID])
    # If instance is stopped or terminated, restart it
    if not response['InstanceStatuses'] or response['InstanceStatuses'][0]['InstanceState']['Name'] != 'running':
        print(f"Restarting instance {INSTANCE_ID}")
        ec2.start_instances(InstanceIds=[INSTANCE_ID])
    else:
        print(f"Instance {INSTANCE_ID} is running normally.")

if __name__ == "__main__":
    check_instance()
