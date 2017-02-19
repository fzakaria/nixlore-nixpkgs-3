From: "Nadrieril" <Nadrieril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: simp_le build fails because of acme dependency
Date: Sun, 19 Feb 2017 22:34:28 +0000
Message-ID: <23008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23008
X-GitHub-Login: Nadrieril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Commit https://github.com/NixOS/nixpkgs/commit/72cda1667b03ac4db3d371719207fb2663ccc75b bumps `pkgs.certbot` version to `0.11.1`, which breaks the build of `simp_le` (https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/admin/simp_le/default.nix) which requires `acme<0.10,>=0.9`.

### Steps to reproduce
Try to build `pkgs.simp_le`.

## Technical details
* Nixpkgs version: 17.03.git.beb5a8af2e

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23008
