From: "mz-pdm" <mz-pdm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zsh info files not linked to info directory
Date: Tue, 08 Mar 2016 09:15:17 +0000
Message-ID: <13753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13753
X-GitHub-Login: mz-pdm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info

To make sure that we are on the same page:
- System: 15.09.1113.23395c4 (Dingo) (applies to nixos-unstable as well)
- Nixpkgs version: "15.09.1113.23395c4" (applies to nixos-unstable as well)
## Describe your issue here

Zsh Info documentation is built and present in
/nix/store/_zsh_/share/zsh-5.0.8/Doc/zsh.info*.  However they are not linked
to /run/current-system/sw/share/info/, so Emacs can't see them.
### Expected result

Zsh Info files are available in /run/current-system/sw/share/info/.
### Actual result

Zsh Info files are not present in /run/current-system/sw/share/info/.
### Steps to reproduce
- Run `emacs'.
- Type `C-h i' (control-h + i).
- Look for "zsh" (it's not present).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13753
