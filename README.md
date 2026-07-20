# Logic App Automation Sandboxes

Starter repository to explore Azure Logic App automation sandbox patterns with practical, minimal examples.

## What This Repo Covers

- Trigger a workflow from HTTP and start an Azure Automation runbook job.
- Poll job status and return a response to the caller.
- Deploy a baseline sandbox environment (Logic App Standard + Automation Account + Storage).
- Extend with your own runbooks and workflow orchestration experiments.

## Repository Layout

- `infra/` - Bicep templates and parameter files for sandbox deployment.
- `workflows/http-to-automation-job/` - Sample Logic App workflow definition.
- `scripts/` - PowerShell helpers for deploy and cleanup.

## Prerequisites

- Azure subscription with permissions to create resources.
- Azure CLI installed and logged in (`az login`).
- PowerShell 7+ recommended.

## Quick Start

1. Clone this repository.
2. Create a resource group:

   ```powershell
   az group create --name rg-logicapp-sandbox --location eastus
   ```

3. Deploy baseline infrastructure:

   ```powershell
   ./scripts/deploy.ps1 -ResourceGroupName rg-logicapp-sandbox -Location eastus -NamePrefix lasbx
   ```

4. Open the deployed Logic App Standard resource and import/update the workflow in:

   - `workflows/http-to-automation-job/workflow.json`

5. Create a runbook in the deployed Automation Account and set these app settings on the Logic App:

   - `SUBSCRIPTION_ID`
   - `RESOURCE_GROUP`
   - `AUTOMATION_ACCOUNT_NAME`
   - `RUNBOOK_NAME`

6. Call the workflow HTTP endpoint with a JSON body:

   ```json
   {
     "jobParameters": {
       "Environment": "Sandbox"
     }
   }
   ```

## Relevant Exploration Ideas

- Add retry and timeout policies around Automation API calls.
- Switch from fixed delay polling to an Until loop with max attempts.
- Add failure scopes with custom diagnostics payload.
- Add a second workflow that schedules nightly sandbox cleanup.

## Notes

This repository is intentionally small and meant for experimentation. Treat it as a lab scaffold, not a production reference.
