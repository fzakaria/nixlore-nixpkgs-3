From: "StillerHarpo" <StillerHarpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vim option not found
Date: Sun, 07 May 2017 19:05:24 +0000
Message-ID: <25584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25584
X-GitHub-Login: StillerHarpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
After adding programs.vim i get this error
error: The option `programs.vim' defined in `/etc/nixos/configuration.nix' does not exist.



### Steps to reproduce
- add the option "programs.vim.defaultEditor = true;" to /etc/nixos/configuration.nix
- run nixos-rebuild switch


## Technical details

* System: 16.09.1942.28dc5c7d22 (Flounder)
* Nix version: nix-env (Nix) 1.11.8
* Nixpkgs version: "16.09.1942.28dc5c7d22"
* Sandboxing enabled: build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25584
