From: "JonasHedEng" <JonasHedEng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fresh install failing (version 17.09.2253.559ebb7ed02)
Date: Fri, 01 Dec 2017 21:03:59 +0000
Message-ID: <32243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32243
X-GitHub-Login: JonasHedEng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
A fresh install of NixOS fails with both the minimal and the graphical installer.
Error message:
`changing mode of /nix/store/<hash>-update-users-groups.pl to 100444: Read-only file system`

### Steps to reproduce
Follow manual to install and on `nixos-install` the error mentioned above appears.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32243
