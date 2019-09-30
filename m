From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: 3.47.1 -> 3.48.0
Date: Mon, 30 Sep 2019 14:03:50 +0000
Message-ID: <69837.r294997824@nixpkgs.nixlore.dev>
In-Reply-To: <69837@nixpkgs.nixlore.dev>
References: <69837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69837#pullrequestreview-294997824
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also, I got this failure:
```
builder for '/nix/store/ijs8ng5xc14dc7jl0sbqbfqm8nv8i3l1-librsvg-2.44.15.drv' failed with exit code 2; last 10 log lines:

  For more information about this error, try `rustc --explain E0506`.
  error: Could not compile `cssparser`.

  To learn more, run the command again with --verbose.
  make[2]: *** [Makefile:1934: /build/librsvg-2.44.15/target/release/librsvg_internals.a] Error 101
  make[2]: Leaving directory '/build/librsvg-2.44.15'
  make[1]: *** [Makefile:1438: all-recursive] Error 1
  make[1]: Leaving directory '/build/librsvg-2.44.15'
  make: *** [Makefile:931: all] Error 2
cannot build derivation '/nix/store/3hrnsjg6ly2p7sy8mbqdnxznrfgm20lc-djvulibre-3.5.27.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2xgz2afir4cispwgmlhbzqs6aqj5i1v4-imagemagick-6.9.9-34.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/4q1g02wqiakclmpbcih5k037gp3xlzxd-calibre-3.48.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5w32bnvqyhkxdd7wrwwrfwm42f1wsna4-env.drv': 1 dependencies couldn't be built
[3 built (1 failed), 0.0 MiB DL]
error: build of '/nix/store/5w32bnvqyhkxdd7wrwwrfwm42f1wsna4-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/69837
1 package failed to build:
calibre
```
