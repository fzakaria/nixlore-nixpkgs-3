From: "djwhitt" <djwhitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tahoe-LAFS service is missing GC parameters
Date: Tue, 25 Apr 2017 19:51:52 +0000
Message-ID: <25216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25216
X-GitHub-Login: djwhitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The Tahoe-LAFS service is missing [GC parameters](https://tahoe-lafs.org/trac/tahoe-lafs/browser/trunk/docs/garbage-collection.rst).

### Steps to reproduce

Look at the [service definition](https://github.com/NixOS/nixpkgs/blob/3ab45f4b369c9c741b55ddedeaac4c797dc61c04/nixos/modules/services/network-filesystems/tahoe.nix).

## Technical details

* System: 17.03.1033.99dfb6dce3 (Gorilla)
* Nix version: nix-env (Nix) 1.11.8
* Nixpkgs version: "17.03.1033.99dfb6dce3"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25216
