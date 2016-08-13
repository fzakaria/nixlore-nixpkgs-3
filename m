From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: grsec, CAP_SYS_ADMIN, and systemd-nspawn (systemd-231)
Date: Sat, 13 Aug 2016 14:41:25 +0000
Message-ID: <17714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17714
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In the hardened-stdenv branch, trying to start a container with i2p in it:

`grsec: use of CAP_SYS_ADMIN in chroot denied for /nix/store/a8q38pvn8d9783q4mbmz3h5072hpp5y6-systemd-231/bin/systemd-nspawn[systemd-nspawn:1493] uid/euid:0/0 gid/egid:0/0, parent /nix/store/a8q38pvn8d978`
### Steps to reproduce
## Technical details
- System: 16.09pre-git (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09pre88185.52a875f

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17714
