From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: update fails for lxqt qt5
Date: Thu, 02 Mar 2017 16:47:09 +0000
Message-ID: <23397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23397
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
downloading Nix expressions from ‘https://d3g5gsiof5omrk.cloudfront.net/nixos/unstable/nixos-17.09pre102441.45344fd/nixexprs.tar.xz’...
downloading ‘https://d3g5gsiof5omrk.cloudfront.net/nixos/unstable/nixos-17.09pre102441.45344fd/nixexprs.tar.xz’... [9071/9121 KiB, 187.6 KiB/s]
unpacking channels...
building Nix...
building the system configuration...
error: undefined variable ‘qt5’ at /nix/store/k888yfl7a8abcy9y6ac1qswl8wzaq6lj-nixos-17.09pre102441.45344fd/nixos/pkgs/desktops/lxqt/default.nix:74:7
(use ‘--show-trace’ to show detailed location information)
```

I assume it has something to do with this?

https://github.com/NixOS/nixpkgs/commit/055c0f4405cf72af40f063919a04590a893ba782#diff-b868212404d6c3cfbef4b767b494f70eL76

### Steps to reproduce

> sudo nixos-rebuild switch --upgrade 

## Technical details

* System: 17.03pre100896.4450327 (Gorilla)
* Nix version: nix-env (Nix) 1.11.6
* Nixpkgs version: "17.09pre102441.45344fd"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23397
