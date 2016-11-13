From: "jerome-diver" <jerome-diver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gdm doesn't care about local fr from configuration.nix file
Date: Sun, 13 Nov 2016 18:38:13 +0000
Message-ID: <20391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20391
X-GitHub-Login: jerome-diver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
when indicate an other local than en_US, it works on tty, and on xserver, but never in gdm. in other distros, users need to create a xorg config file for keyboard device and pass this information for gdm be able to read and consider it...
So from your manual, no indication around how to do that with nixos.
I'm searching for a solution, no one find on IRC nixos channel to...

### Steps to reproduce
install gdm display manager with nixos and try to use an azerty keyboard for login desktop (good luck)

## Technical details

* System: nixos-16.09
* Nix version: 1.11.4 (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20391
