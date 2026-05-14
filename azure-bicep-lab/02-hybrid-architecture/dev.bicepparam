using 'main.bicep'

param projectName = 'superapp'
param adminLogin = 'adminyoandy'
param webAppSku = 'B1'            // Camada básica/barata ideal para múltiplos apps em Dev
param sqlDbSku = 'Basic'         // Banco de dados econômico
param adminPassword = 'Segredo@Azure2026!' // Lembrar de usar uma senha forte
