
targetScope = 'subscription'

param location string = 'norwayeast'

resource demoRg 'Microsoft.Resources/resourceGroups@2024-03-01' = {
  name: 'rg-bicep-demo'
  location: location
  tags: {
    project: 'azure-infrastructure-project'
    environment: 'lab'
    managedBy: 'Bicep'
    purpose: 'Bicep demonstration'
  }
}

output resourceGroupName string = demoRg.name
