From: "NikolaMandic" <NikolaMandic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virtualbox guest additions grsecurity desktop
Date: Sun, 05 Jun 2016 22:06:49 +0000
Message-ID: <16016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16016
X-GitHub-Login: NikolaMandic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

it .12 version seems not to work with newer kernels and .20 version does not work properly

did anybody try grsecurity with desktop package
 it does not seem to work with none except xfce
and then clipboard wont work
in the virtualbox I must say  no cp between host and guest
 anybody using it ?
gnome3 crashes kde4 crashes
and kde5 loads but nothing is shown
not sure if I had to do more than enable it
### Steps to reproduce

enable grsec and desktop in virtualbox with guest additions on latest nix
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
- Nix version: (run `nix-env --version`)
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16016
