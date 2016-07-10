From: "zarelit" <zarelit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unable to lock screen in xfce
Date: Sun, 10 Jul 2016 19:15:52 +0000
Message-ID: <16845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16845
X-GitHub-Login: zarelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

It's not possible to lock screen in xfce unless "xlockmore" is installed.
### Steps to reproduce
1. Add `services.xserver.desktopManager.xfce.enable = true;` in configuration.nix
2. Login in XFCE and try to lock without success
3. `nix-env -i xlockmore` and then retry to lock
## Technical details
- System: NixOS Emu
- Nix version: 1.11.2
- Nixpkgs version: "16.03.973.8bf31d7"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16845
