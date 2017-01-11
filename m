From: "spy-tech" <spy-tech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Broadcom based Bluetooth does not work on Dell XPS 15 9550
Date: Wed, 11 Jan 2017 08:28:29 +0000
Message-ID: <21797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21797
X-GitHub-Login: spy-tech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The manual solution for Ubuntu here should be adapted and automated such that it runs out of the box: http://askubuntu.com/questions/632336/bluetooth-broadcom-43142-isnt-working-on-ubuntu

```
# dmesg
[  947.674489] Bluetooth: hci0: BCM: chip id 102
[  947.690495] Bluetooth: hci0: BCM20703A1
[  947.691487] Bluetooth: hci0: BCM (001.001.005) build 0000
[  947.691533] bluetooth hci0: Direct firmware load for brcm/BCM-0a5c-6410.hcd failed with error -2
[  947.691534] Bluetooth: hci0: BCM: Patch brcm/BCM-0a5c-6410.hcd not found
```


### Steps to reproduce
See URL above

## Technical details
16.09

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21797
