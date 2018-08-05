From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cddlib: 0.94i -> 0.94j
Date: Sun, 05 Aug 2018 16:12:53 +0000
Message-ID: <44508.c410530492@nixpkgs.nixlore.dev>
In-Reply-To: <44508@nixpkgs.nixlore.dev>
References: <44508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44508#issuecomment-410530492
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44508&attempt_id=b9997268-79a8-4261-975e-397ebe92a060)

Attempted: cddlib

Partial log (click to expand)
```
shrinking /nix/store/9vg71444jax02bqdb59dffv12fyw3kgs-cddlib-0.94j/bin/redcheck
shrinking /nix/store/9vg71444jax02bqdb59dffv12fyw3kgs-cddlib-0.94j/bin/lcdd
shrinking /nix/store/9vg71444jax02bqdb59dffv12fyw3kgs-cddlib-0.94j/bin/scdd
shrinking /nix/store/9vg71444jax02bqdb59dffv12fyw3kgs-cddlib-0.94j/lib/libcddgmp.so.0.0.0
shrinking /nix/store/9vg71444jax02bqdb59dffv12fyw3kgs-cddlib-0.94j/lib/libcdd.so.0.0.0
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9vg71444jax02bqdb59dffv12fyw3kgs-cddlib-0.94j/lib  /nix/store/9vg71444jax02bqdb59dffv12fyw3kgs-cddlib-0.94j/bin
patching script interpreter paths in /nix/store/9vg71444jax02bqdb59dffv12fyw3kgs-cddlib-0.94j
checking for references to /build in /nix/store/9vg71444jax02bqdb59dffv12fyw3kgs-cddlib-0.94j...
/nix/store/9vg71444jax02bqdb59dffv12fyw3kgs-cddlib-0.94j
```
