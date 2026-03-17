# Terraform Init
The terraform init command is the initialization step. You must run this command before any others when starting a new project or pulling an existing configuration from version control.
What it does:
## Backend Initialization:
 It configures the "backend," which is where Terraform stores the State File (the record of what infrastructure actually exists). This could be your local disk, an AWS S3 bucket, or Terraform Cloud.
## Provider Installation:
 It scans your code for provider blocks (like AWS, Azure, or Google Cloud) and downloads the necessary plugins required to communicate with those APIs.
## Module Installation:
 If your code references external modules, init downloads the source code for those modules.
## Key takeaway:
 Think of init like running npm install or pip install. It sets up the environment so Terraform has the tools it needs to work.

# Terraform Plan
The terraform plan command is the preview step. It allows you to see exactly what Terraform intends to do before making any real changes to your infrastructure.
What it does:
## Speculative Execution:
 It reads your current configuration files and compares them against the current state of your deployed infrastructure.
## Dependency Mapping:
 It determines the correct order in which resources must be created, updated, or destroyed.
## Output Summary:
 It provides a detailed list of actions, usually summarized at the bottom as:
Plan: X to add, Y to change, Z to destroy.
## Why use it?
- Safety: It acts as a "dry run" to catch errors or unintended deletions before they happen.
- Collaboration: In a team environment, you can save a plan to a file and have a peer review it before it is executed.
