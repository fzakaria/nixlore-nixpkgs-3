From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boehmgc: 7.6.4 -> 7.6.6
Date: Sat, 21 Apr 2018 02:32:39 +0000
Message-ID: <39292.c383260914@nixpkgs.nixlore.dev>
In-Reply-To: <39292@nixpkgs.nixlore.dev>
References: <39292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39292#issuecomment-383260914
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39292&attempt_id=d09fb5c3-d790-42d0-97f8-534d043f6b70)

Attempted: boehmgc

Partial log (click to expand)
```
Patching '/nix/store/37li9h8h1sfwwwaxc7f6is0xk6zlm0wz-boehm-gc-7.6.6-dev/lib/pkgconfig/bdw-gc.pc' includedir to output /nix/store/37li9h8h1sfwwwaxc7f6is0xk6zlm0wz-boehm-gc-7.6.6-dev
strip is /nix/store/f44c6wn75kk2r4i0bvappi6yrlj2m8b9-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/8db0pzd1wjcaqy5gx8w549xrmmk73330-boehm-gc-7.6.6/lib
patching script interpreter paths in /nix/store/8db0pzd1wjcaqy5gx8w549xrmmk73330-boehm-gc-7.6.6
strip is /nix/store/f44c6wn75kk2r4i0bvappi6yrlj2m8b9-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/37li9h8h1sfwwwaxc7f6is0xk6zlm0wz-boehm-gc-7.6.6-dev/lib
patching script interpreter paths in /nix/store/37li9h8h1sfwwwaxc7f6is0xk6zlm0wz-boehm-gc-7.6.6-dev
strip is /nix/store/f44c6wn75kk2r4i0bvappi6yrlj2m8b9-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/wjvvzf99q5wixn3mns26d3kja8f3glv8-boehm-gc-7.6.6-doc
/nix/store/8db0pzd1wjcaqy5gx8w549xrmmk73330-boehm-gc-7.6.6
```
