# Soon Workforce Management - Salesforce Package

Smart workforce management and auto-scheduling platform that automates shift planning, forecasting, and team coordination directly inside Salesforce. Perfect for contact centers, operations, and service teams.

This package embeds the Soon Workforce Management application into Salesforce using a Lightning Web Component. The Soon application is hosted at https://salesforce.soon.works and is seamlessly integrated into the Salesforce interface.

## 🚀 Quick Start

```bash
# Clone this repository
git clone https://github.com/YOUR_ORG/soon-workforce-management.git
cd soon-workforce-management

# Deploy to a scratch org
sf org create scratch --definition-file config/project-scratch-def.json --alias soon-dev --set-default
sf project deploy start
sf org assign permset --name Soon_Workforce_Management_User
sf org open
```

Then navigate to the App Launcher and open "Soon Workforce Management".

## 📦 Package Contents

- **Lightning Web Component** (`soonEmbedded`) - Embeds the Soon application via iframe with full-height responsive design
- **Lightning App** - "Soon Workforce Management" application
- **FlexiPage** - App page layout optimized for full-screen experience
- **CSP Trusted Site** - Security configuration for https://salesforce.soon.works
- **Permission Set** - User access control

## 📖 Documentation

For detailed deployment instructions, troubleshooting, and customization options, see [DEPLOYMENT.md](./DEPLOYMENT.md).

## 🔧 Quick Deploy Commands

### Deploy to Sandbox/Production
```bash
sf org login web --alias my-org
sf project deploy start --target-org my-org
sf org assign permset --name Soon_Workforce_Management_User --target-org my-org
```

### Validate Before Deployment
```bash
sf project deploy validate --target-org my-org
```

## 📁 Project Structure

```
force-app/main/default/
├── lwc/soonEmbedded/          # Lightning Web Component
├── tabs/                       # Custom tab definition
├── applications/               # Lightning app definition
├── flexipages/                 # App page layout
├── cspTrustedSites/           # Security configuration
└── permissionsets/            # User permissions
```

## 🛠️ Development

### Test Locally
```bash
npm install
npm run lint
npm run test:unit
```

### Format Code
```bash
npm run prettier
```

## 📚 Salesforce Resources

- [Salesforce Extensions Documentation](https://developer.salesforce.com/tools/vscode/)
- [Salesforce CLI Setup Guide](https://developer.salesforce.com/docs/atlas.en-us.sfdx_setup.meta/sfdx_setup/sfdx_setup_intro.htm)
- [Salesforce DX Developer Guide](https://developer.salesforce.com/docs/atlas.en-us.sfdx_dev.meta/sfdx_dev/sfdx_dev_intro.htm)
- [Salesforce CLI Command Reference](https://developer.salesforce.com/docs/atlas.en-us.sfdx_cli_reference.meta/sfdx_cli_reference/cli_reference.htm)
