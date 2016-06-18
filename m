From: "paraseba" <paraseba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VirtualBox appliance doesn't start graphic environment
Date: Sat, 18 Jun 2016 22:58:32 +0000
Message-ID: <16321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16321
X-GitHub-Login: paraseba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Importing the Virtualbox appliance from https://nixos.org/releases/nixos/latest-ova-x86_64-linux and importing it into Virtualbox doesn't work as expected. It should launch an X11 environment but the window manager fails to start.

It's important because probably this is one of the main ways people give NixOS a try.
### Steps to reproduce

Follow the steps in https://nixos.org/nixos/download.html#virtualbox-appliances  start the VM. No graphic environment.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16321
