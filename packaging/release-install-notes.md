<!-- suci-install-notes -->
## How to install

Download the file for your computer from **Assets** below.

### Mac

For Macs with an Apple chip (M1 or later, 2020 onwards). The app needs some free
helper software called GTK, which you install once with Homebrew.

1. If you do not have Homebrew, install it by following the one-line
   instruction at <https://brew.sh>.
2. Open **Terminal** (in Applications → Utilities), paste this line and press Return:

   ```sh
   brew install gtk4 adwaita-icon-theme librsvg
   ```

3. Download `suci-@VERSION@-macos-arm64.zip` and double-click it to unzip it.
4. Drag **Suci** into your **Applications** folder.
5. Double-click **Suci** to start it. The first time, macOS will say it cannot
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
