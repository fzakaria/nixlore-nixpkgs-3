From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: 1.26.2 -> 1.27.0
Date: Thu, 21 Jun 2018 22:02:05 +0000
Message-ID: <42347.c399257441@nixpkgs.nixlore.dev>
In-Reply-To: <42347@nixpkgs.nixlore.dev>
References: <42347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42347#issuecomment-399257441
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42347&attempt_id=2e595b40-a32d-4442-9f7c-932d69b540bb)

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
builder for '/nix/store/c1hqcaqi70556xnz9gcqfqz674vyxhwi-rustc-1.27.0.drv' failed with exit code 1
error: build of '/nix/store/c1hqcaqi70556xnz9gcqfqz674vyxhwi-rustc-1.27.0.drv' failed
```
