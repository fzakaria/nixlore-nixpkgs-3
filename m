From: "jascase901" <jascase901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: google chrome mirror possibly down
Date: Sun, 27 Nov 2016 06:16:18 +0000
Message-ID: <20748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20748
X-GitHub-Login: jascase901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Google chrome fails to download. Complains for 404 error

### Steps to reproduce
## Add google-chrome to pkgs in configuration.nix
environment.systemPackages = with pkgs; [
  google-chrome
  ...
];

## rebuild nix
nixos-rebuild switch 

## Technical details

[build.txt](https://github.com/NixOS/nixpkgs/files/614583/build.txt)

* System: 16.09.1119.ece0cea (Flounder)
* Nix version: nix-env (Nix) 1.11.4
* Nixpkgs version:"16.09.1119.ece0cea"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20748
