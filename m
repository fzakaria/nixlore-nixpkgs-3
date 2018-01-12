From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: palemoon: .desktop not executable, doesn't include icon in file.
Date: Fri, 12 Jan 2018 05:09:42 +0000
Message-ID: <33770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33770
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I installed Pale Moon and I noticed it didn't show up in KDE, I checked the usr/share/applications/palemoon.desktop file and it is missing both the +x bit and the icon name. (Possibly missing the icon itself)

### Steps to reproduce
Install Pale Moon.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.11.0, NixOS, 18.03pre125026.f607771d0f5 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-18.03pre125026.f607771d0f5"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33770
