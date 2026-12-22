$SubscriptionId = az account show --query id -o tsv

az group create `
  --name drum-machine `
  --location westus3

aca sandboxgroup create `
  -g my-rg `
  --name my-sandbox-group `
  --location westus3 `
  -s $SubscriptionId `
  --set-config
