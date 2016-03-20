From: "ben0x539" <ben0x539@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mumble-1.3.0-git-2015-11-08 doesn't show icons
Date: Sun, 20 Mar 2016 17:20:53 +0000
Message-ID: <14084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14084
X-GitHub-Login: ben0x539
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info
- Kernel: Linux vigil 4.4.5 #1-NixOS SMP Wed Mar 9 23:35:58 UTC 2016 x86_64 GNU/Linux
- System: 16.09pre78848.9549257 (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09pre78848.9549257"
## Describe your issue here

Most icons, for example in the toolbar, the tray area, and beside items in the various tree views in the GUI, are missing in mumble_git.

`nix-env -iA kde5.breeze-icons` seems to be a workaround, even though afaict most of those icons are mumble-specific and not part of breeze.
### Expected result

![](http://i.imgur.com/axI6W00.png)
### Actual result

![](http://i.imgur.com/41MIT8U.png)
### Steps to reproduce

`nix-env -iA nixos.mumble_git`, without having installed `nixos.kde5.breeze-icons` or presumably other parts of of kde that pull that in.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14084
