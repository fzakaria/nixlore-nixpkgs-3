From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3-gaps: 4.15.0.1 -> 4.16
Date: Fri, 09 Nov 2018 22:40:50 +0000
Message-ID: <50080.c437517742@nixpkgs.nixlore.dev>
In-Reply-To: <50080@nixpkgs.nixlore.dev>
References: <50080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50080#issuecomment-437517742
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50080&attempt_id=8f948738-6003-4bb4-9cf4-3335008f3980)

The following builds were skipped because they don't evaluate on x86_64-darwin: i3-gaps

Partial log (click to expand)
```
Cannot nix-instantiate `i3-gaps' because:
error: assertion failed at /private/var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-ndndx-vm/pkgs/stdenv/generic/make-derivation.nix:180:18

```
