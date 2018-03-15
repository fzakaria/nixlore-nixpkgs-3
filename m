From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itstool: 2.0.2 -> 2.0.4
Date: Thu, 15 Mar 2018 02:09:07 +0000
Message-ID: <37028.c373236572@nixpkgs.nixlore.dev>
In-Reply-To: <37028@nixpkgs.nixlore.dev>
References: <37028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37028#issuecomment-373236572
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37028&attempt_id=ba16f7a9-fef2-4b17-944a-5219c7b6a9fc)

Attempted: itstool

Partial log (click to expand)
```
 /nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/mkdir -p '/nix/store/2qcql88jycpvhp849g3ysa6p06v1rya1-itstool-2.0.4/share/man/man1'
 /nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/install -c -m 644 itstool.1 '/nix/store/2qcql88jycpvhp849g3ysa6p06v1rya1-itstool-2.0.4/share/man/man1'
make[2]: Leaving directory '/private/tmp/nix-build-itstool-2.0.4.drv-0/itstool-2.0.4'
make[1]: Leaving directory '/private/tmp/nix-build-itstool-2.0.4.drv-0/itstool-2.0.4'
post-installation fixup
gzipping man pages under /nix/store/2qcql88jycpvhp849g3ysa6p06v1rya1-itstool-2.0.4/share/man/
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/2qcql88jycpvhp849g3ysa6p06v1rya1-itstool-2.0.4/bin
patching script interpreter paths in /nix/store/2qcql88jycpvhp849g3ysa6p06v1rya1-itstool-2.0.4
/nix/store/2qcql88jycpvhp849g3ysa6p06v1rya1-itstool-2.0.4
```
