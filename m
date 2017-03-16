From: "phile314-fh" <phile314-fh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cura starts, but slicing doesn't work
Date: Thu, 16 Mar 2017 12:52:07 +0000
Message-ID: <23951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23951
X-GitHub-Login: phile314-fh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Cura 2.4.0 starts, but no slicing happens after a 3d model is loaded. Right lower status box always says "Preparing to slice...", never completes.


### Steps to reproduce

Open Cura
Load 3D stl model
"Preparing to slice" appears in right lower status box.

Expected result:
Slicing finishes.

## Technical details

* System: NixOS 17.03.git.f68da97 (Hummingbird)
* Nix version: 1.11.7
* Nixpkgs version: Nixos-unstable, commit 2839b101f927be5daab7948421de00a6f6c084ae

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23951
