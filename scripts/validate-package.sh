#!/bin/bash

# Soon Workforce Management - Package Validation Script
# This script validates the package structure and required files

echo "🔍 Validating Soon Workforce Management Package..."
echo ""

# Color codes
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

ERRORS=0
WARNINGS=0

# Check required files
check_file() {
    if [ -f "$1" ]; then
        echo -e "${GREEN}✓${NC} Found: $1"
    else
        echo -e "${RED}✗${NC} Missing: $1"
        ((ERRORS++))
    fi
}

echo "📦 Checking Lightning Web Component files..."
check_file "force-app/main/default/lwc/soonEmbedded/soonEmbedded.js"
check_file "force-app/main/default/lwc/soonEmbedded/soonEmbedded.html"
check_file "force-app/main/default/lwc/soonEmbedded/soonEmbedded.css"
check_file "force-app/main/default/lwc/soonEmbedded/soonEmbedded.js-meta.xml"
echo ""

echo "🔐 Checking security configuration..."
check_file "force-app/main/default/cspTrustedSites/Soon_Works.cspTrustedSite-meta.xml"
echo ""

echo "🎨 Checking UI components..."
check_file "force-app/main/default/tabs/Soon_Workforce_Management.tab-meta.xml"
check_file "force-app/main/default/applications/Soon_Workforce_Management.app-meta.xml"
check_file "force-app/main/default/flexipages/Soon_Workforce_Management.flexipage-meta.xml"
echo ""

echo "👥 Checking permissions..."
check_file "force-app/main/default/permissionsets/Soon_Workforce_Management_User.permissionset-meta.xml"
echo ""

echo "📄 Checking documentation..."
check_file "README.md"
check_file "DEPLOYMENT.md"
echo ""

# Check if Salesforce CLI is installed
echo "🛠️  Checking Salesforce CLI..."
if command -v sf &> /dev/null; then
    echo -e "${GREEN}✓${NC} Salesforce CLI (sf) is installed"
    sf version
else
    echo -e "${RED}✗${NC} Salesforce CLI (sf) not found"
    echo -e "${YELLOW}⚠${NC}  Install from: https://developer.salesforce.com/tools/salesforcecli"
    ((ERRORS++))
fi
echo ""

# Check for Node.js
echo "📦 Checking Node.js..."
if command -v node &> /dev/null; then
    echo -e "${GREEN}✓${NC} Node.js is installed: $(node --version)"
else
    echo -e "${YELLOW}⚠${NC}  Node.js not found (optional for development)"
    ((WARNINGS++))
fi
echo ""

# Summary
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
if [ $ERRORS -eq 0 ]; then
    echo -e "${GREEN}✓ Package validation successful!${NC}"
    echo ""
    echo "Next steps:"
    echo "1. Deploy to scratch org: sf org create scratch --definition-file config/project-scratch-def.json --alias soon-dev --set-default"
    echo "2. Push source: sf project deploy start"
    echo "3. Assign permission set: sf org assign permset --name Soon_Workforce_Management_User"
    echo "4. Open org: sf org open"
    exit 0
else
    echo -e "${RED}✗ Validation failed with $ERRORS error(s)${NC}"
    exit 1
fi

