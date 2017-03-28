From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kde remember screen setups for aditional screens, but doesnt allow to change them
Date: Tue, 28 Mar 2017 14:51:49 +0000
Message-ID: <24408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24408
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

plasma5 remembered my main screen should be disable when my external monitor is attached,
now that i had a cable issue and the other monitor did not work as expected, it was impossible to alter that setting because whenever i attached the screen not working correctly the one that was working got turned off

i presume this should be an upstream issue?

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24408
