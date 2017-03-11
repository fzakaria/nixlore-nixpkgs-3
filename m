From: "Mounium" <Mounium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Only one monitor is working when one is plugged into CPU (Intel) the other into GPU (AMD)
Date: Sat, 11 Mar 2017 10:20:53 +0000
Message-ID: <23744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23744
X-GitHub-Login: Mounium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Having a R9 380 AMD GPU and an Intel i5-4690, with BIOS settings enabled to power both, NixOS only recognises the GPU, while I can get this config to work on Ubuntu. 


### Steps to reproduce
I use the Gnome Shell, and no other relevant configuration option. 


## Technical details

* System: 17.09pre102667.2839b10 (Hummingbird)
* Nix version: nix-env (Nix) 1.11.7
* Nixpkgs version: 17.09pre102667.2839b10

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23744
