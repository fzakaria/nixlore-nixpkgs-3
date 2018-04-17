From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Remove legacy cross compilation stuff
Date: Tue, 17 Apr 2018 20:55:27 +0000
Message-ID: <39087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39087
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

A goal of mine for 18.09 is to get rid of some legacy cross compilation stuff. We can now use "crossSystem" to accomplish the same thing.

- [x] pkgs/development/compilers/arm-frc-linux-gnueabi-gcc/
- [ ] pkgs/development/misc/avr/
- [ ] pkgs/development/compiler/gcc-arm-embedded/
- [ ] pkgs/development/compilers/mentor/

We want to make sure we have easy alternatives for the above. This might include providing aliases if they are needed. Also we might want to have Hydra build toolchains for AVR and ARM embedded.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39087
