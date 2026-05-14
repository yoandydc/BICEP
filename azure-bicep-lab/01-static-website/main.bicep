param location string = 'eastus'
param storageName string = 'site${uniqueString(resourceGroup().id)}'

// 1. Criar a conta de armazenamento
resource storageAccount 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: storageName
  location: location
  sku: {
    name: 'Standard_LRS'
  }
  kind: 'StorageV2'
  properties: {
    accessTier: 'Hot'
    encryption: {
      services: {
        blob: {
          enabled: true
        }
      }
      keySource: 'Microsoft.Storage'
    }
  }
}

// 2. Definir o serviço de Blob de forma nativa
resource blobService 'Microsoft.Storage/storageAccounts/blobServices@2023-01-01' = {
  parent: storageAccount
  name: 'default'
}

// Saídas úteis para o terminal
output storageName string = storageAccount.name
output webEndpoint string = storageAccount.properties.primaryEndpoints.web
