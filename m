From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gwenview segfaults when viewing images
Date: Tue, 01 May 2018 09:02:09 +0000
Message-ID: <39802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39802
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Gwenview starts and displays folder structures and thumbnails, but segfaults whenever I want to view an image.

### Steps to reproduce

1. Launch gwenview
2. Navigate to a folder containing images
3. Focus on an image and press enter

## Technical details

I _don't_ have `services.xserver.desktopManager.plasma5.enable = true;` in my config, and I'm running xmonad.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.18, NixOS, 18.03.132083.06c576b0525 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos-18.03"`
 - channels(turion): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39802
