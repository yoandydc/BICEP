param location string = resourceGroup().location
param projectName string
param adminLogin string

@secure()
@minLength(12)
param adminPassword string

// Parâmetros que virão dos arquivos .bicepparam
param webAppSku string
param sqlDbSku string

// Forçamos o nome do projeto a ser minúsculo e sem hifens para evitar erros de validação
var cleanProjectName = replace(toLower(projectName), '-', '')
var suffix = substring(uniqueString(resourceGroup().id), 0, 6)

// 1. Plano de Serviço usando o SKU variável
resource appServicePlan 'Microsoft.Web/serverfarms@2023-12-01' = {
  name: 'plan-${cleanProjectName}-${suffix}'
  location: location
  sku: { name: webAppSku }
}

// 2. API Backend (Centralizada)
resource apiApp 'Microsoft.Web/sites@2023-12-01' = {
  name: 'api-${cleanProjectName}-${suffix}'
  location: location
  properties: {
    serverFarmId: appServicePlan.id
    httpsOnly: true
    siteConfig: {
      // Configuração automática de CORS para o Frontend Web
      cors: {
        allowedOrigins: [
          'https://web-${cleanProjectName}-${suffix}.azurewebsites.net'
        ]
      }
    }
  }
}

// 3. Frontend Web
resource webApp 'Microsoft.Web/sites@2023-12-01' = {
  name: 'web-${cleanProjectName}-${suffix}'
  location: location
  properties: {
    serverFarmId: appServicePlan.id
    httpsOnly: true
    siteConfig: {
      appSettings: [
        {
          name: 'API_URL'
          value: 'https://${apiApp.properties.defaultHostName}'
        }
      ]
    }
  }
}

// 4. SQL Server (Garante nome totalmente em minúsculo)
resource sqlServer 'Microsoft.Sql/servers@2022-05-01-preview' = {
  name: 'sql-${cleanProjectName}-${suffix}'
  location: location
  properties: {
    administratorLogin: adminLogin
    administratorLoginPassword: adminPassword
  }
}

// 5. Banco de Dados SQL
resource sqlDb 'Microsoft.Sql/servers/databases@2022-05-01-preview' = {
  parent: sqlServer
  name: 'db-${cleanProjectName}'
  location: location
  sku: { name: sqlDbSku }
}

// 6. Storage Account para arquivos de mídia
resource storage 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: 'st${cleanProjectName}${suffix}'
  location: location
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
}

// 7. Firewall: Permite que a API e serviços internos acessem o Banco
resource sqlFirewall 'Microsoft.Sql/servers/firewallRules@2022-05-01-preview' = {
  parent: sqlServer
  name: 'AllowAzureServices'
  properties: {
    startIpAddress: '0.0.0.0'
    endIpAddress: '0.0.0.0'
  }
}

// Saídas para controle do administrador
output apiUrl string = apiApp.properties.defaultHostName
output webUrl string = webApp.properties.defaultHostName
