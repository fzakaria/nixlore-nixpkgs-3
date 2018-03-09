From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c-ares: 1.13.0 -> 1.14.0
Date: Fri, 09 Mar 2018 18:02:41 +0000
Message-ID: <36486.c371894673@nixpkgs.nixlore.dev>
In-Reply-To: <36486@nixpkgs.nixlore.dev>
References: <36486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36486#issuecomment-371894673
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36486&attempt_id=bce05a25-8a05-43bf-8b08-8d4c82d2c579)

Partial log (click to expand)
```
 /nix/store/ymcv585sxlnijvi89cz2yydlzcvf9hza-coreutils-8.29/bin/mkdir -p '/nix/store/jnjv6f2q9zfm1b5s71ad084vnx7r839k-c-ares-1.14.0/lib/pkgconfig'
 /nix/store/ymcv585sxlnijvi89cz2yydlzcvf9hza-coreutils-8.29/bin/install -c -m 644 libcares.pc '/nix/store/jnjv6f2q9zfm1b5s71ad084vnx7r839k-c-ares-1.14.0/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-c-ares-1.14.0.drv-0/c-ares-1.14.0'
make[1]: Leaving directory '/private/tmp/nix-build-c-ares-1.14.0.drv-0/c-ares-1.14.0'
post-installation fixup
gzipping man pages under /nix/store/jnjv6f2q9zfm1b5s71ad084vnx7r839k-c-ares-1.14.0/share/man/
strip is /nix/store/sd1yb0p2yx3ak2qkz1a687zw5zlmbnzg-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/jnjv6f2q9zfm1b5s71ad084vnx7r839k-c-ares-1.14.0/lib
patching script interpreter paths in /nix/store/jnjv6f2q9zfm1b5s71ad084vnx7r839k-c-ares-1.14.0
/nix/store/jnjv6f2q9zfm1b5s71ad084vnx7r839k-c-ares-1.14.0
```
