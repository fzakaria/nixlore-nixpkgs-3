From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memcached: 1.5.9 -> 1.5.10
Date: Fri, 17 Aug 2018 05:37:16 +0000
Message-ID: <45190.c413762759@nixpkgs.nixlore.dev>
In-Reply-To: <45190@nixpkgs.nixlore.dev>
References: <45190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45190#issuecomment-413762759
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45190&attempt_id=3a67c06d-3800-4c32-bcf4-7a0221356a6f)

Attempted: memcached

Partial log (click to expand)
```
make[1]: Leaving directory '/build/memcached-1.5.10'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/s4qdazpg5hcz5bpgx2cm7kzcnmbaf57m-memcached-1.5.10
shrinking /nix/store/s4qdazpg5hcz5bpgx2cm7kzcnmbaf57m-memcached-1.5.10/bin/memcached
gzipping man pages under /nix/store/s4qdazpg5hcz5bpgx2cm7kzcnmbaf57m-memcached-1.5.10/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s4qdazpg5hcz5bpgx2cm7kzcnmbaf57m-memcached-1.5.10/bin
patching script interpreter paths in /nix/store/s4qdazpg5hcz5bpgx2cm7kzcnmbaf57m-memcached-1.5.10
checking for references to /build in /nix/store/s4qdazpg5hcz5bpgx2cm7kzcnmbaf57m-memcached-1.5.10...
/nix/store/s4qdazpg5hcz5bpgx2cm7kzcnmbaf57m-memcached-1.5.10
```
