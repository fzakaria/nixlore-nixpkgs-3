From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brotli: 1.0.3 -> 1.0.4
Date: Thu, 12 Apr 2018 16:30:34 +0000
Message-ID: <38861.c380866292@nixpkgs.nixlore.dev>
In-Reply-To: <38861@nixpkgs.nixlore.dev>
References: <38861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38861#issuecomment-380866292
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38861&attempt_id=1ed26aa7-af94-4e55-9818-fd58d088a24f)

Attempted: brotli

Partial log (click to expand)
```
checking for references to /build in /nix/store/1p2ig7bsq55gm5f9x66igbgfafwghmms-brotli-1.0.4-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/i24q5a9sqvi5m1h6injkgdb21gq4zhh7-brotli-1.0.4-lib
shrinking /nix/store/i24q5a9sqvi5m1h6injkgdb21gq4zhh7-brotli-1.0.4-lib/lib/libbrotlicommon.so.1.0.4
shrinking /nix/store/i24q5a9sqvi5m1h6injkgdb21gq4zhh7-brotli-1.0.4-lib/lib/libbrotlidec.so.1.0.4
shrinking /nix/store/i24q5a9sqvi5m1h6injkgdb21gq4zhh7-brotli-1.0.4-lib/lib/libbrotlienc.so.1.0.4
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i24q5a9sqvi5m1h6injkgdb21gq4zhh7-brotli-1.0.4-lib/lib
patching script interpreter paths in /nix/store/i24q5a9sqvi5m1h6injkgdb21gq4zhh7-brotli-1.0.4-lib
checking for references to /build in /nix/store/i24q5a9sqvi5m1h6injkgdb21gq4zhh7-brotli-1.0.4-lib...
/nix/store/gifrqjdfw5wcjjhwdgvdm6iascgqn3m2-brotli-1.0.4
```
