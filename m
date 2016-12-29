From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome3.sushi fails to start
Date: Thu, 29 Dec 2016 23:51:41 +0000
Message-ID: <21509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21509
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Seems to be a dependency issue. I haven't been able to find a ClutterGdk typelib in any package.
`(sushi-start:11729): Gjs-WARNING **: JS ERROR: Error: Requiring ClutterGdk, version none: Typelib file for namespace 'ClutterGdk' (any version) not found`



### Steps to reproduce
(may require a non-GNOME environment to reproduce)
`nix-env -iA nixos.gnome3.sushi && sushi`


## Technical details

* System: 16.09.1349.ce7e9cb
* Nix version: nix-env (Nix) 1.11.4
* Nixpkgs version: "16.09.1349.ce7e9cb"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21509
