From: "fleimgruber" <fleimgruber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VirtualBox appliance does not boot to KDE login
Date: Sun, 30 Oct 2016 22:53:10 +0000
Message-ID: <20007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20007
X-GitHub-Login: fleimgruber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Using the official VirtualBox `.ova` from [here](https://d3g5gsiof5omrk.cloudfront.net/nixos/16.09/nixos-16.09.877.5b08a40/nixos-16.09.877.5b08a40-x86_64-linux.ova), no KDE login appears, contrary to the description following it ("... When the KDE login screen appears ...").
### Steps to reproduce

Download, install and start `.ova` as described on http://nixos.org/nixos/download.html.
## Technical details
- VirtualBox 5.0.28

`journalctl` log http://pastebin.com/eG3EFVxX.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20007
