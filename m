From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpd: add nfs and smb support
Date: Fri, 03 Aug 2018 19:16:35 +0000
Message-ID: <43934.c410350408@nixpkgs.nixlore.dev>
In-Reply-To: <43934@nixpkgs.nixlore.dev>
References: <43934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43934#issuecomment-410350408
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43934&attempt_id=8d44dd9f-65f6-4af8-bc69-3244445499a0)

Attempted: mpd

Partial log (click to expand)
```
                                                          ^
1 error generated.
make[2]: *** [Makefile:558: libnfs_la-socket.lo] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-libnfs-3.0.0.drv-0/source/lib'
make[1]: *** [Makefile:462: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-libnfs-3.0.0.drv-0/source'
make: *** [Makefile:371: all] Error 2
builder for '/nix/store/jal6g9awparfzcj6fwdwg8p4dpmsxrx3-libnfs-3.0.0.drv' failed with exit code 2
cannot build derivation '/nix/store/apnmdplvx8iv0fd9sxw9007nd7qh92iy-mpd-0.20.20.drv': 1 dependencies couldn't be built
error: build of '/nix/store/apnmdplvx8iv0fd9sxw9007nd7qh92iy-mpd-0.20.20.drv' failed
```
