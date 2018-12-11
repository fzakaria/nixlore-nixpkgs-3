From: "memberbetty" <memberbetty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: google-chrome-stable segfaults on image upload
Date: Tue, 11 Dec 2018 14:00:04 +0000
Message-ID: <51870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51870
X-GitHub-Login: memberbetty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I installed `google-chrome` `Version 71.0.3578.80 (Official Build) (64-bit)`  (master), because google-chrome in 18.09 didn't work for another reason (it crashed on startup and the version in master was supposed to solve that), but when I tried to upload an image, I got an immediate segmentation fault.

### Steps to reproduce
Press Browse on https://imgur.com/upload.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.87, NixOS, 18.09.git.b352d47 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1571.7795a7ad5f0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51870
