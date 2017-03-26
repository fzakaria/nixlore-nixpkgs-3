From: "Mounium" <Mounium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mouse and keyboard doesn't work with X.Org after update
Date: Sun, 26 Mar 2017 10:37:24 +0000
Message-ID: <24348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24348
X-GitHub-Login: Mounium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
After updating NixOS to latest unstable channel mouse and keyboard doesn't work at all using X.Org, I could only restart my computer with Magic SysRq key. 
Here is the journalctl log (only kernel messages) from the boot:
[https://gist.github.com/Mounium/1000bb203662473e34aca5dbf57fc0bf](url)

Using `-p err` these two logs show up (although the second one is normal, it happens during normal boot as well without any appearant problem)
```
márc 26 11:57:15 eni kernel: usb 1-3: device descriptor read/64, error -71
márc 26 11:57:17 eni kernel: amdgpu 0000:01:00.0: Invalid PCI ROM header signature: expecting 0xaa55, got 0xffff
```

### Steps to reproduce



## Technical details

* System: 17.09pre104410.65593e6 (Hummingbird)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24348
