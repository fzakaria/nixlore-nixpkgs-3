From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: epiphany: TLS/SSL support
Date: Sun, 24 Jul 2016 00:05:38 +0000
Message-ID: <17221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17221
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I installed Epiphany on NixOS with XFCE but can't load pages with TLS encryption.
### Steps to reproduce
1. install epiphany on [this configuration](https://github.com/davidak/nixos-config/blob/29dbbb8f9e48f8351160956ef63469c7f8cfdbd6/default-desktop/configuration.nix)
2. open a random website with TLS, for example https://nixos.org/
3. get `TLS/SSL support not available; install glib-networking.`
4. just installing `gnome3.glib_networking` doesn't help, it schould be a dependencie of epiphany
## Technical details
- System: NixOS 16.09pre87354.d217279 (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09pre87354.d217279" (nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17221
