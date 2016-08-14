From: "apriori" <apriori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kernel panic: nixos 16.03 (also 16.09 pre) minimal, livecd 64bit while starting systemd-udevd
Date: Sun, 14 Aug 2016 17:49:29 +0000
Message-ID: <17735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17735
X-GitHub-Login: apriori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

While just booting the iso image, my notebook, an hp spectre x360 with an i7-6500U, the kernel panics on startup of systemd-udevd in cpu_idle. The screen turns black and the keyboard leds blink indicating the kernel panic.
### Steps to reproduce

Boot with kernel param "systemd.confirm_spawn=true"
## Technical details
- Nix version: 16.03, 16.09 pre

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17735
