From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Restore cross-patch-shebangs branch
Date: Thu, 01 Nov 2018 19:17:30 +0000
Message-ID: <49608.c435154454@nixpkgs.nixlore.dev>
In-Reply-To: <49608@nixpkgs.nixlore.dev>
References: <49608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49608#issuecomment-435154454
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49608&attempt_id=5d7e9c52-0833-4365-9d1e-dbc7d1a2bad9)

Attempted: stdenv

Partial log (click to expand)
```
/nix/store/x9lh9vz8szz0xnl1wyb4ssrl26gl46rn-stdenv-linux
shrinking /nix/store/n8nd6zdmr0rccgkwmxdscpx5afi5p0qr-findutils-4.6.0/bin/find
gzipping man pages under /nix/store/n8nd6zdmr0rccgkwmxdscpx5afi5p0qr-findutils-4.6.0/share/man/
strip is /nix/store/8zbl35kgg8v7gircl3pvy9027vslll1q-bootstrap-tools/bin/strip
stripping (with command strip and flags -S) in /nix/store/n8nd6zdmr0rccgkwmxdscpx5afi5p0qr-findutils-4.6.0/libexec  /nix/store/n8nd6zdmr0rccgkwmxdscpx5afi5p0qr-findutils-4.6.0/bin
checking for references to /build in /nix/store/n8nd6zdmr0rccgkwmxdscpx5afi5p0qr-findutils-4.6.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/7d2lcd5gkmqnhw1nf7i1lkq98brjcx6r-findutils-4.6.0-info
strip is /nix/store/8zbl35kgg8v7gircl3pvy9027vslll1q-bootstrap-tools/bin/strip
checking for references to /build in /nix/store/7d2lcd5gkmqnhw1nf7i1lkq98brjcx6r-findutils-4.6.0-info...
building '/nix/store/ir36kzlvnkx329g6wi068z9nnnyc64mx-stdenv-linux.drv'...
```
