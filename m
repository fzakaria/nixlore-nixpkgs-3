From: "rkoe" <rkoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: beep: can not open device
Date: Wed, 01 Nov 2017 23:08:23 +0000
Message-ID: <31112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31112
X-GitHub-Login: rkoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

beep does not work.

$ beep
Could not open /dev/tty0 or /dev/vc/0 for writing
open: No such file or directory

### Steps to reproduce

see above

## Technical details

* System: NixOS: 17.09.1927.6a0a00d91e
* Nix version: nix-env (Nix) 1.11.15

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31112
