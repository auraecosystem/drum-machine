import uuid
from azure.mgmt.authorization import AuthorizationManagementClient

ROLE = "Container Apps SandboxGroup Data Owner"
scope = (
    f"/subscriptions/{SUBSCRIPTION_ID}"
    f"/resourceGroups/{RESOURCE_GROUP}"
    f"/providers/Microsoft.App/sandboxGroups/my-group"
)

auth = AuthorizationManagementClient(credential, SUBSCRIPTION_ID)
role_def = next(auth.role_definitions.list(scope, filter=f"roleName eq '{ROLE}'"))
auth.role_assignments.create(
    scope,
    str(uuid.uuid4()),
    {
        "role_definition_id": role_def.id,
        "principal_id": PRINCIPAL_ID,
        "principal_type": "User",  # or "ServicePrincipal"
    },
)
