import { LightningElement } from 'lwc';

export default class SoonEmbedded extends LightningElement {
    soonUrl = 'https://salesforce.soon.works';
    
    get iframeSource() {
        return this.soonUrl;
    }

    connectedCallback() {
        // Optional: Add message listener for postMessage communication
        window.addEventListener('message', this.handleMessage.bind(this));
    }

    disconnectedCallback() {
        window.removeEventListener('message', this.handleMessage.bind(this));
    }

    handleMessage(event) {
        // Verify origin for security
        if (event.origin === 'https://salesforce.soon.works') {
            // Handle messages from Soon application if needed
            console.log('Message from Soon:', event.data);
        }
    }
}

