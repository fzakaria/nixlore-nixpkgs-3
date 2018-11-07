From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3: 4.15 -> 4.16
Date: Wed, 07 Nov 2018 08:02:44 +0000
Message-ID: <49757.c436537283@nixpkgs.nixlore.dev>
In-Reply-To: <49757@nixpkgs.nixlore.dev>
References: <49757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49757#issuecomment-436537283
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49757&attempt_id=223f9598-a785-4b63-aa06-b0ead0967e2c)

The following builds were skipped because they don't evaluate on x86_64-darwin: i3

Partial log (click to expand)
```
Cannot nix-instantiate `i3' because:
error: assertion failed at /private/var/lib/ofborg/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/lnl7-mac/pkgs/stdenv/generic/make-derivation.nix:178:18

```
