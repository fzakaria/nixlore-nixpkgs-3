From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Predictable interface names are gone on unstable
Date: Thu, 11 Jan 2018 10:39:35 +0000
Message-ID: <33738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33738
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
After rebooting into current unstable (f607771d0f5e4fa905afff1c772febd9f3103e1a) interface names have reverted to old style (eth0, ...) despite nixos-option networking.usePredictableInterfaceNames reporting the set value as true.

I'm using linuxPackages_latest, which is 4.14.12, but I'm not sure it's relevant.

## Technical details
```
$ nix-info
system: "x86_64-linux", multi-user?: yes, version: nix-env (Nix) 1.12pre5810_5d5b931f, channels(root): "", nixpkgs: /home/sarah/src/nixpkgs
```
nixpkgs version: f607771d0f5e4fa905afff1c772febd9f3103e1a

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33738
