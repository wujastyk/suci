<!-- suci-install-notes -->
## How to install

Download the file for your computer from **Assets** below.

### Mac

For Macs with an Apple chip (M1 or later, 2020 onwards). The app needs some free
helper software called GTK, which you install once with Homebrew.

1. Open **Terminal** (in Applications → Utilities). This is a window where you
   type or paste a line of text and press Return to run it.
2. If you do not have Homebrew, go to <https://brew.sh>, copy the line shown
   under "Install Homebrew", paste it into Terminal and press Return.
   - It asks for your Mac password. Nothing appears on screen as you type it,
     not even dots. That is normal: type the password and press Return.
   - It takes several minutes. When it finishes it may show a few lines under
     "Next steps". Copy those lines, paste them into Terminal and press Return.
3. Paste this line into Terminal and press Return:

   ```sh
   brew install gtk4 adwaita-icon-theme librsvg
   ```

4. Download `suci-@VERSION@-macos-arm64.zip` and double-click it to unzip it.
5. Drag **Suci** into your **Applications** folder.
6. Double-click **Suci** to start it. The first time, macOS will say it cannot
   check the app. Click **Done**, open **System Settings → Privacy & Security**,
   scroll down and click **Open Anyway**. On macOS 14 or older you can instead
   Control-click **Suci**, choose **Open**, then **Open** again. You only do
   this once.

Older Macs with an Intel chip cannot use this download. Build Sūcī yourself
with the steps in [BUILDING.md](https://github.com/wujastyk/suci/blob/main/BUILDING.md#macos).

### Windows 10 or 11

Download `suci-@VERSION@-windows-x64.zip`, unzip it anywhere, and start **Suci.bat**.

### Linux Mint 22 or Ubuntu 24.04

Download `suci_@VERSION@_amd64.deb` and double-click it, or run
`sudo apt install ./suci_@VERSION@_amd64.deb`. Then start **Sūcī** from the menu.
