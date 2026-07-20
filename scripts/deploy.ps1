param(
    [Parameter(Mandatory = $true)]
    [string]$ResourceGroupName,

    [Parameter(Mandatory = $false)]
    [string]$Location = "eastus",

    [Parameter(Mandatory = $false)]
    [ValidateLength(3, 12)]
    [string]$NamePrefix = "lasbx"
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

Write-Host "Ensuring resource group exists: $ResourceGroupName ($Location)"
az group create --name $ResourceGroupName --location $Location | Out-Null

Write-Host "Deploying sandbox infrastructure..."
az deployment group create `
  --resource-group $ResourceGroupName `
  --template-file "./infra/main.bicep" `
  --parameters namePrefix=$NamePrefix location=$Location

Write-Host "Deployment complete."
Write-Host "Next steps:"
Write-Host "1. Assign Logic App managed identity rights on the Automation account (Automation Operator role)."
Write-Host "2. Add app settings: SUBSCRIPTION_ID, RESOURCE_GROUP, AUTOMATION_ACCOUNT_NAME, RUNBOOK_NAME."
Write-Host "3. Import workflows/http-to-automation-job/workflow.json into your Logic App Standard app."
