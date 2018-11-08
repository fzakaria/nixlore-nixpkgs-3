From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: 5.0.0 -> 5.0.1
Date: Thu, 08 Nov 2018 21:22:20 +0000
Message-ID: <49945.c437160565@nixpkgs.nixlore.dev>
In-Reply-To: <49945@nixpkgs.nixlore.dev>
References: <49945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49945#issuecomment-437160565
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49945&attempt_id=1e754f37-8a44-48e6-ba53-e0d2d7fc435b)

Attempted: redis

Partial log (click to expand)
```
    INSTALL install
    INSTALL install
    INSTALL install
    INSTALL install
make[1]: Leaving directory '/private/tmp/nix-build-redis-5.0.1.drv-0/redis-5.0.1/src'
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ll2s23435s9xnf34wdhkvlq5krx65svs-redis-5.0.1/bin
patching script interpreter paths in /nix/store/ll2s23435s9xnf34wdhkvlq5krx65svs-redis-5.0.1
/nix/store/ll2s23435s9xnf34wdhkvlq5krx65svs-redis-5.0.1
```
