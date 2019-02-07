From: "memberbetty" <memberbetty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd: Empty name in error message
Date: Thu, 07 Feb 2019 12:39:21 +0000
Message-ID: <55382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55382
X-GitHub-Login: memberbetty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When rebuilding the system, I see: 

> Failed to start local-fs.target: Unit -.mount is masked.

I'd expect to see something like "the unit specified on [line:column] is masked" or something that outright forbids to have empty names.

### Steps to reproduce

?

## Technical details

- system: `"x86_64-linux"`
 - host os: `Linux 4.14.95, NixOS, 18.09.git.8008d0b (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1571.7795a7ad5f0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55382
