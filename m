From: "cmpadden" <cmpadden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Neovim does not build on OS X
Date: Sat, 11 Jun 2016 19:20:57 +0000
Message-ID: <16152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16152
X-GitHub-Login: cmpadden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`Neovim` does not build as the dependency `libmpack` is not supported on `x86_64-darwin`. With `allowBroken` set to true the `libmpack` dependency fails to build.
### Steps to reproduce

``` bash
$ nix-env -i neovim
```
## Technical details
- System: OS X Darwin 15.5.0 x86_64
- Nix version: 1.11.2
- Nixpkgs version: 16.09pre-git

/cc @manveru @garbas

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16152
