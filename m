From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.utilmacros: 1.19.1 -> 1.19.2
Date: Mon, 19 Mar 2018 00:43:43 +0000
Message-ID: <37342.c374071875@nixpkgs.nixlore.dev>
In-Reply-To: <37342@nixpkgs.nixlore.dev>
References: <37342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37342#issuecomment-374071875
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37342&attempt_id=594dceb4-6a44-4470-bd7c-6426ad13baeb)

Attempted: xorg.utilmacros

Partial log (click to expand)
```
make  install-data-hook
make[2]: Entering directory '/private/tmp/nix-build-util-macros-1.19.2.drv-0/util-macros-1.19.2'
rm -f /nix/store/ikqacia3kzbcffdr95flnb7psnwzg5b1-util-macros-1.19.2/share/aclocal/xorgversion.m4
make[2]: Leaving directory '/private/tmp/nix-build-util-macros-1.19.2.drv-0/util-macros-1.19.2'
make[1]: Leaving directory '/private/tmp/nix-build-util-macros-1.19.2.drv-0/util-macros-1.19.2'
propagating requisites
post-installation fixup
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/ikqacia3kzbcffdr95flnb7psnwzg5b1-util-macros-1.19.2
/nix/store/ikqacia3kzbcffdr95flnb7psnwzg5b1-util-macros-1.19.2
```
