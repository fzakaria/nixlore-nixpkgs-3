From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Please add 17.09 AMIs
Date: Sun, 01 Oct 2017 02:58:25 +0000
Message-ID: <29976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29976
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The 17.09 release has been tagged but [the AMIs have not yet been updated](https://github.com/NixOS/nixpkgs/blob/6b922a62202fc89c9142ab626fac9b64b4c3e4fc/nixos/modules/virtualisation/ec2-amis.nix). Please update `ec2-amis.nix` with AMIs.

### Steps to reproduce

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29976
