From: "MasseGuillaume" <MasseGuillaume@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chromium crashes on copy (ctrl + c)
Date: Thu, 05 Apr 2018 12:57:42 +0000
Message-ID: <38464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38464
X-GitHub-Login: MasseGuillaume
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

chromium crashes when copying text

### Steps to reproduce

select some text
hit ctrl + c or right click + copy
tab crashes with: Aw, Snap!

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.86, NixOS, 17.09.3222.21693048d72 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(gui): `""`
 - channels(root): `"nixos-17.09.3222.21693048d72"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

Chromium: Version 65.0.3325.162 (Developer Build) (64-bit)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38464
