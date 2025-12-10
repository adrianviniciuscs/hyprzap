const { app, BrowserWindow } = require('electron');
const path = require('path');
const fs = require('fs');

const THEME_PATH = path.join(__dirname, '..', 'assets', 'theme.css');
const CHROME_USER_AGENT = 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36';

let mainWindow = null;

function injectTheme() {
    if (!mainWindow || mainWindow.isDestroyed()) return;

    try {
        if (fs.existsSync(THEME_PATH)) {
            const css = fs.readFileSync(THEME_PATH, 'utf-8');
            mainWindow.webContents.insertCSS(css);
            console.log('[Theme] Injected');
        }
    } catch (error) {
        console.error('[Theme] Error:', error.message);
    }
}

function createWindow() {
    mainWindow = new BrowserWindow({
        width: 1100,
        height: 750,
        title: 'hyprzap',
        autoHideMenuBar: true,
        backgroundColor: '#00000000',
        transparent: true,
        webPreferences: {
            nodeIntegration: false,
            contextIsolation: true,
            sandbox: true,
            spellcheck: true,
        },
    });

    mainWindow.webContents.setUserAgent(CHROME_USER_AGENT);

    mainWindow.on('page-title-updated', (e) => {
        e.preventDefault();
        mainWindow.setTitle('hyprzap');
    });

    mainWindow.webContents.on('did-finish-load', () => injectTheme());

    mainWindow.on('closed', () => {
        mainWindow = null;
    });

    mainWindow.webContents.setWindowOpenHandler(({ url }) => {
        require('electron').shell.openExternal(url);
        return { action: 'deny' };
    });

    mainWindow.loadURL('https://web.whatsapp.com');
}

app.whenReady().then(() => {
    createWindow();
    app.on('activate', () => {
        if (BrowserWindow.getAllWindows().length === 0) createWindow();
    });
});

app.on('window-all-closed', () => {
    if (process.platform !== 'darwin') app.quit();
});
