From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: 1.26.2 -> 1.27.0
Date: Thu, 21 Jun 2018 22:02:25 +0000
Message-ID: <42347.c399257538@nixpkgs.nixlore.dev>
In-Reply-To: <42347@nixpkgs.nixlore.dev>
References: <42347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42347#issuecomment-399257538
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42347&attempt_id=9034c185-3e50-4ec4-952f-fbb55c1e54e6)

Attempted: rustc

Partial log (click to expand)
```
applying patch /nix/store/fn8kr2ybfkaakdsc0vhzpvi31m3wq6js-net-tcp-disable-tests.patch
patching file src/libstd/net/tcp.rs
Hunk #8 succeeded at 1518 (offset 90 lines).
applying patch /nix/store/bfk7gzpbnm5lndagwmvnv6ymg00vq0yx-stdsimd-disable-doctest.patch
patching file src/stdsimd/coresimd/x86/mod.rs
Hunk #1 FAILED at 279.
Hunk #2 FAILED at 301.
2 out of 2 hunks FAILED -- saving rejects to file src/stdsimd/coresimd/x86/mod.rs.rej
builder for '/nix/store/82lwrfaiscbnqp2gpy6mk042lqpg0vj2-rustc-1.27.0.drv' failed with exit code 1
error: build of '/nix/store/82lwrfaiscbnqp2gpy6mk042lqpg0vj2-rustc-1.27.0.drv' failed
```
