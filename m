From: "rebeka-catalina" <rebeka-catalina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Undefined variable 'placeholder' after pipewire cleanup
Date: Sun, 01 Apr 2018 06:19:46 +0000
Message-ID: <38285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38285
X-GitHub-Login: rebeka-catalina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Can't run software updates because

``
error: undefined variable ‘placeholder’ at /nix/store/f6brq23x3l16612vkhw8wklaz2zvzdyn-nixpkgs-18.09pre133932.ee28e35ba37/nixpkgs/pkgs/development/libraries/pipewire/default.nix:37:46
``

wich came in with commit ``0bf6fb76f5ec8e218b5d93bbb3ef50ee22cb0827``

### Steps to reproduce

For me commands like ``nix-env -u '*'`` or ``nix-env -qaP`` don't work anymore and I don't know what to do now.

## Technical details

- system: `"x86_64-linux"`
 - host os: `Linux 4.9.76-gentoo-r1, Gentoo, noversion`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(rebeka): `"nixpkgs-18.03pre126798.42b9b8f7c86"`
 - channels(root): `"nixpkgs-18.09pre133932.ee28e35ba37"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38285
