From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add a way to filter trusted Certificate Authorities
Date: Sat, 03 Sep 2016 03:16:37 +0000
Message-ID: <18242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18242
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

There are ways to add to CAs, but not to remove any from the default generated cacert.
### Steps to reproduce

see:
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/security/ca.nix
https://github.com/NixOS/nixpkgs/blob/master/pkgs/data/misc/cacert/default.nix
## Technical details
- System: 16.09pre90208.f19c961 (Flounder)
- Nix version: nix-env (Nix) 1.11.3
- Nixpkgs version: 16.09pre90208.f19c961

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18242
