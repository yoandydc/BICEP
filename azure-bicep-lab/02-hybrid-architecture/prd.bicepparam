using 'main.bicep'

param projectName = 'superapp'
param adminLogin = 'adminprod'
param webAppSku = 'P1v2'          // Camada Premium para suportar tráfego real
param sqlDbSku = 'S1'            // Camada Standard com melhor performance e IOPS
param adminPassword = 'Producao@Master2026!'
