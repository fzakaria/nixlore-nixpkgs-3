From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] altcoins.litecoin: 0.16.2 -> 0.16.3
Date: Sat, 27 Oct 2018 12:31:55 +0000
Message-ID: <49247.c433616418@nixpkgs.nixlore.dev>
In-Reply-To: <49247@nixpkgs.nixlore.dev>
References: <49247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49247#issuecomment-433616418
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49247&attempt_id=192b2b11-77e8-4438-8958-1e80b7451b70)

Attempted: altcoins.litecoin

Partial log (click to expand)
```
shrinking /nix/store/f35af3321h0gzfgjzg5y3vq6z1c7ld09-litecoin-0.16.3/bin/litecoin-tx
shrinking /nix/store/f35af3321h0gzfgjzg5y3vq6z1c7ld09-litecoin-0.16.3/bin/litecoin-cli
shrinking /nix/store/f35af3321h0gzfgjzg5y3vq6z1c7ld09-litecoin-0.16.3/bin/litecoind
shrinking /nix/store/f35af3321h0gzfgjzg5y3vq6z1c7ld09-litecoin-0.16.3/lib/libbitcoinconsensus.so.0.0.0
gzipping man pages under /nix/store/f35af3321h0gzfgjzg5y3vq6z1c7ld09-litecoin-0.16.3/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f35af3321h0gzfgjzg5y3vq6z1c7ld09-litecoin-0.16.3/lib  /nix/store/f35af3321h0gzfgjzg5y3vq6z1c7ld09-litecoin-0.16.3/bin
patching script interpreter paths in /nix/store/f35af3321h0gzfgjzg5y3vq6z1c7ld09-litecoin-0.16.3
checking for references to /build in /nix/store/f35af3321h0gzfgjzg5y3vq6z1c7ld09-litecoin-0.16.3...
/nix/store/f35af3321h0gzfgjzg5y3vq6z1c7ld09-litecoin-0.16.3
```
