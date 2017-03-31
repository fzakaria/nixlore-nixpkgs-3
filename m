From: "matklad" <matklad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxqt: fix qtsvg attribute
Date: Fri, 31 Mar 2017 20:37:30 +0000
Message-ID: <23588.c290823466@nixpkgs.nixlore.dev>
In-Reply-To: <23588@nixpkgs.nixlore.dev>
References: <23588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23588#issuecomment-290823466
X-GitHub-Login: matklad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I still get this error on 17.03:

```
λ sudo nixos-rebuild switch  --upgrade                                              
downloading Nix expressions from ‘https://d3g5gsiof5omrk.cloudfront.net/nixos/17.03/nixos-17.03.849.1849e69/nixexprs.tar.xz’...
downloading ‘https://d3g5gsiof5omrk.cloudfront.net/nixos/17.03/nixos-17.03.849.1849e69/nixexprs.tar.xz’... [0/0 KiB, 0.0 KiB/s [5727/8269 KiB, 5712.0 KiB/s]
unpacking channels...
created 2 symlinks in user environment
building Nix...
building the system configuration...
error: undefined variable ‘qt5’ at /nix/store/fch32x6q39062w24xif0cghwb4xdsa5s-nixos-17.03.849.1849e69/nixos/pkgs/desktops/lxqt/default.nix:74:7
(use ‘--show-trace’ to show detailed location information)
```
