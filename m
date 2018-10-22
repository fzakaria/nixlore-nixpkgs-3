From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: 4.0.11 -> 5.0.0
Date: Mon, 22 Oct 2018 07:43:03 +0000
Message-ID: <48783.c431762736@nixpkgs.nixlore.dev>
In-Reply-To: <48783@nixpkgs.nixlore.dev>
References: <48783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48783#issuecomment-431762736
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48783&attempt_id=b0d82dfb-7bc9-4fc1-b004-29ff13aa2690)

Attempted: redis

Partial log (click to expand)
```
    INSTALL install
    INSTALL install
    INSTALL install
    INSTALL install
make[1]: Leaving directory '/private/tmp/nix-build-redis-5.0.0.drv-0/redis-5.0.0/src'
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/mijn2b4p5rd6cm2qrv366djxv8q56965-redis-5.0.0/bin
patching script interpreter paths in /nix/store/mijn2b4p5rd6cm2qrv366djxv8q56965-redis-5.0.0
/nix/store/mijn2b4p5rd6cm2qrv366djxv8q56965-redis-5.0.0
```
