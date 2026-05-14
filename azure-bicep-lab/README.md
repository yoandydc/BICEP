# Azure Bicep & Infrastructure as Code (IaC) Labs

Este repositório contém meus laboratórios práticos de automação de infraestrutura na nuvem Microsoft Azure utilizando **Azure Bicep**, focado em boas práticas de mercado, governança e otimização de custos (FinOps).

## 🚀 Projetos Inclusos

### 1. Hospedagem de Site Estático (`01-static-website`)
*   **O que faz:** Cria uma Conta de Armazenamento (Storage Account) otimizada para custo e ativa o recurso nativo de Static Website.
*   **Conceitos:** Uso de strings únicas (`uniqueString`), outputs de propriedades nativas e isolamento de recursos de dados.

### 2. Arquitetura Híbrida Web + Mobile (`02-hybrid-architecture`)
*   **O que faz:** Provisiona uma infraestrutura completa para um projeto com aplicativo móvel e portal web consumindo a mesma API Backend e um Banco de Dados SQL unificado.
*   **Conceitos:** Reutilização de código através de **Arquivos de Parâmetros (`.bicepparam`)**, isolamento de ambientes (Dev vs Prod), controle de SKUs para economia de custos e configuração de regras de CORS automatizadas.

### 3. Migração de ARM para Bicep (`03-arm-migration`)
*   **O que faz:** Engenharia reversa de templates legados em JSON (ARM) para a sintaxe moderna do Bicep.
*   **Conceitos:** Uso do comando `bicep decompile` e correção de schemas malformados.

## 🛠️ Tecnologias e Ferramentas Utilizadas
*   **Microsoft Azure** (Web Apps, Azure SQL, Storage Accounts, App Service Plans)
*   **Azure Bicep** & Bicep CLI
*   **Azure PowerShell** (Módulo `Az`)
*   **Visual Studio Code** (Extensão Bicep + IA Assistant)

## ⚖️ Boas Práticas Implementadas
*   **Idempotência:** Scripts projetados para atualizar recursos existentes sem destruir dados (*update in-place*).
*   **Validação Segura:** Uso mandatório do comando `What-If` para prever alterações antes do deploy em ambientes críticos.
*   **Segurança:** Parâmetros protegidos com o decorador `@secure()` para evitar exposição de credenciais.
