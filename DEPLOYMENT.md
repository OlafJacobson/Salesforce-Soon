# Soon Workforce Management - Salesforce Package

This package embeds the Soon Workforce Management application (hosted at https://salesforce.soon.works) into Salesforce using a Lightning Web Component.

## Package Contents

### Lightning Web Component
- **soonEmbedded** - The main LWC component that embeds the Soon application via iframe
  - `soonEmbedded.js` - Component logic with postMessage support
  - `soonEmbedded.html` - Component template with iframe
  - `soonEmbedded.css` - Styling for full-screen display
  - `soonEmbedded.js-meta.xml` - Component metadata configuration

### Security Configuration
- **CSP Trusted Site** - `Soon_Works.cspTrustedSite-meta.xml`
  - Whitelists https://salesforce.soon.works for iframe embedding
  - Enables frame-src, connect-src, img-src, media-src, and style-src

### User Interface
- **Custom Tab** - `Soon_Workforce_Management.tab-meta.xml`
  - Creates a tab for easy access to the Soon application
- **FlexiPage** - `Soon_Workforce_Management.flexipage-meta.xml`
  - Lightning App Page layout for the component
- **Application** - `Soon_Workforce_Management.app-meta.xml`
  - Lightning App that includes the Soon tab

### Permissions
- **Permission Set** - `Soon_Workforce_Management_User.permissionset-meta.xml`
  - Grants access to the application and tab
  - Assign to users who need access to Soon

## Deployment Instructions

### Option 1: Deploy to Scratch Org (Development)

```bash
# Create a scratch org
sf org create scratch --definition-file config/project-scratch-def.json --alias soon-dev --set-default

# Push the source to the scratch org
sf project deploy start

# Assign the permission set to your user
sf org assign permset --name Soon_Workforce_Management_User

# Open the org
sf org open
```

### Option 2: Deploy to Sandbox/Production

```bash
# Authenticate to your org
sf org login web --alias my-org

# Deploy the package
sf project deploy start --target-org my-org

# Assign the permission set to users
sf org assign permset --name Soon_Workforce_Management_User --target-org my-org
```

### Option 3: Using Metadata API

```bash
# Deploy using metadata API
sf project deploy start --source-dir force-app --target-org my-org
```

## Post-Deployment Steps

1. **Assign Permission Set**
   - Navigate to Setup → Users → Permission Sets
   - Open "Soon Workforce Management User"
   - Click "Manage Assignments"
   - Add users who need access

2. **Access the Application**
   - Click the App Launcher (9 dots icon)
   - Search for "Soon Workforce Management"
   - Click to open the application
   - Or navigate directly to the "Soon" tab

3. **Verify CSP Settings** (if needed)
   - Navigate to Setup → CSP Trusted Sites
   - Verify "Soon_Works" is listed and active
   - If the iframe doesn't load, ensure the CSP settings are properly deployed

## Component Features

- **Full-screen embedding** - The component takes up the full available space
- **Responsive design** - Adapts to different screen sizes
- **PostMessage support** - Ready for bi-directional communication with the Soon app
- **Security** - Uses CSP Trusted Sites for secure iframe loading
- **Configurable** - Exposed to App Pages, Record Pages, Home Pages, and Tabs

## Troubleshooting

### Iframe doesn't load
1. Check CSP Trusted Sites in Setup
2. Verify https://salesforce.soon.works is accessible from your network
3. Check browser console for security errors

### Tab not visible
1. Ensure the permission set is assigned to the user
2. Check that the app is visible in the App Launcher
3. Verify the tab is added to the application

### Component not found
1. Ensure all files are deployed successfully
2. Run `sf project deploy start` again
3. Check deployment status with `sf project deploy report`

## Customization

### Changing the URL
Edit `force-app/main/default/lwc/soonEmbedded/soonEmbedded.js`:
```javascript
soonUrl = 'https://your-custom-url.com';
```

### Adjusting Height
Edit the height property in the component's js-meta.xml file or configure it in the Lightning App Builder.

### Adding Communication
The component includes a postMessage listener. Enhance the `handleMessage` method to process messages from the Soon application.

## Support

For issues specific to:
- **Salesforce deployment**: Check Salesforce logs and deployment reports
- **Soon application**: Contact Soon support
- **Integration**: Review browser console and Salesforce debug logs

