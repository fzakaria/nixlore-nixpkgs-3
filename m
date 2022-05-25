From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdenv: always pass --build, --host to configure
Date: Wed, 25 May 2022 00:37:42 +0000
Message-ID: <87909.c1136564379@nixpkgs.nixlore.dev>
In-Reply-To: <87909@nixpkgs.nixlore.dev>
References: <87909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87909#issuecomment-1136564379
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
artturin@nixos ~/nixpkgs (git)-[always-cross] % nix build -f ./nixos/release-combined.nix nixos.iso_plasma5 nixos.iso_gnome nixos.ova                                                               
> configure flags: --prefix=/nix/store/8zc1lgi4wknsap5ajmzlbf8pvrqjigcy-discount-2.2.7b --shared --debian-glitch --pkg-config --h1-title --build=x86_64-unknown-linux-gnu --host=x86_64-unknown-linux-gnu                                                                   
> Bad option --build=x86_64-unknown-linux-gnu.
Use --help to show options                                                          
For full logs, run 'nix log /nix/store/08hq8q0s44f7pv9kznnb93px7i51h35s-discount-2.2.7b.drv'.
```

Wine and home-assistant built successfully
