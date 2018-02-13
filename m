From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] psol, ngx_pagespeed: 1.13.35.1 -> 1.13.35.2
Date: Tue, 13 Feb 2018 21:26:10 +0000
Message-ID: <34430.c365409542@nixpkgs.nixlore.dev>
In-Reply-To: <34430@nixpkgs.nixlore.dev>
References: <34430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34430#issuecomment-365409542
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34430&attempt_id=b2e66e6f-cffc-41a6-a606-de287ed58534)

Partial log (click to expand)
```
Package ‘psol-1.13.35.2’ in /private/var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/lnl7-mac/pkgs/development/libraries/psol/generic.nix:9 is not supported on ‘x86_64-darwin’, refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.

```
