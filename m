From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gitFull has msmtp not wrapped successfully
Date: Sun, 20 Mar 2016 22:02:19 +0000
Message-ID: <14092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14092
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info

To make sure that we are on the same page:
- Kernel: `Linux yuu 4.3.6 #1-NixOS SMP Fri Feb 19 22:35:24 UTC 2016 x86_64 GNU/Linux`
- System: `16.09pre78286.0bf8a1a (Emu)`
- Nix version: `nix-env (Nix) 1.11.2`
- Nixpkgs version: `"16.09pre78286.0bf8a1a"`
## Describe your issue here

`gitFull` has `msmtp` not wrapped and looks for `/usr/bin/msmtp`.
### Steps to reproduce

Try to `git send-email` a patch generated with `git format-patch`

---

Maintainers of git: @peti , @the-kenny , @wmertens

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14092
