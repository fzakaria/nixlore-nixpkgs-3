From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot build texlive.luatex on latest unstable
Date: Thu, 06 Oct 2016 15:20:26 +0000
Message-ID: <19301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19301
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description / Steps to reproduce

``` bash
nix-shell -p texlive.luatex --pure --show-trace
error: while evaluating the attribute ‘nativeBuildInputs’ of the derivation ‘shell’ at /nix/store/zcdzalwzz4s71vd6iv7340ljs73qn1ip-nixos-17.03pre92039.adfcc2d/nixos/pkgs/build-support/trivial-builders.nix:10:14:
cannot coerce a set to a string, at /nix/store/zcdzalwzz4s71vd6iv7340ljs73qn1ip-nixos-17.03pre92039.adfcc2d/nixos/pkgs/build-support/trivial-builders.nix:10:14
```
## Technical details
- System: 17.03pre92039.adfcc2d (Gorilla)
- Nix version: nix-env (Nix) 1.11.4
- Nixpkgs version: "17.03pre92039.adfcc2d"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19301
