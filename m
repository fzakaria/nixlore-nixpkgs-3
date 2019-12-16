From: "thibran" <thibran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Sway not listed in SDDM sessions
Date: Mon, 16 Dec 2019 20:29:40 +0000
Message-ID: <75793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75793
X-GitHub-Login: thibran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
After installing Sway and SDDM on NixOS stable and rebooting, SDDM starts but has no Sway entry.

nixos/modules/programs/sway.nix

**To Reproduce**
Steps to reproduce the behavior:
```
services.xserver.enable = true;
services.xserver.displayManager.sddm.enable = true;
programs.sway.enable = true;
```

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.3, NixOS, 19.09.1590.d85e435b7bd (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.1590.d85e435b7bd"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75793
