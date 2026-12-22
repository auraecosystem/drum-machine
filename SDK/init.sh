from azure.identity import DefaultAzureCredential
from azure.containerapps.sandbox import SandboxGroupManagementClient

mgmt = SandboxGroupManagementClient(
    DefaultAzureCredential(),
    subscription_id=SUBSCRIPTION_ID,
    resource_group=RESOURCE_GROUP,
)
mgmt.create_group("drum-machine", location="westus3")
