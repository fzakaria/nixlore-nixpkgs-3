From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't run gnome-shell-extension-tool because of "No module named 'gi'"
Date: Wed, 13 Apr 2016 09:27:23 +0000
Message-ID: <14651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14651
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
### Steps to reproduce
``` shellCommands
$ gnome-shell-extension-tool --create-extension
Traceback (most recent call last):
  File "/run/current-system/sw/bin/gnome-shell-extension-tool", line 20, in <module>
    from gi.repository import Gio
ImportError: No module named 'gi'
```
## Technical details
- System: NixOS: 16.09.git.ec690eeM (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09.git.ec690eeM

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14651
