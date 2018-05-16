From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dyncall: install cmake modules, man pages, use upstream's preferred URL
Date: Wed, 16 May 2018 21:22:55 +0000
Message-ID: <40615.c389670178@nixpkgs.nixlore.dev>
In-Reply-To: <40615@nixpkgs.nixlore.dev>
References: <40615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40615#issuecomment-389670178
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40615&attempt_id=10cb937d-5fd6-41b8-8f40-93ee9dbf2f4c)

Attempted: dyncall

Partial log (click to expand)
```
mkdir -p /nix/store/irkflayn040217cb3a8z7c5hsj518v6m-dyncall-1.0/include
cp libdynload_s.a /nix/store/irkflayn040217cb3a8z7c5hsj518v6m-dyncall-1.0/lib
cp /private/tmp/nix-build-dyncall-1.0.drv-0/dyncall-1.0/./dynload/dynload.h  /nix/store/irkflayn040217cb3a8z7c5hsj518v6m-dyncall-1.0/include
make[1]: Leaving directory '/private/tmp/nix-build-dyncall-1.0.drv-0/dyncall-1.0/dynload'
post-installation fixup
gzipping man pages under /nix/store/irkflayn040217cb3a8z7c5hsj518v6m-dyncall-1.0/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/irkflayn040217cb3a8z7c5hsj518v6m-dyncall-1.0/lib
patching script interpreter paths in /nix/store/irkflayn040217cb3a8z7c5hsj518v6m-dyncall-1.0
/nix/store/irkflayn040217cb3a8z7c5hsj518v6m-dyncall-1.0
```
