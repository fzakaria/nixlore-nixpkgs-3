From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerstat: 0.02.17 -> 0.02.18
Date: Wed, 08 Aug 2018 18:31:31 +0000
Message-ID: <44728.c411506959@nixpkgs.nixlore.dev>
In-Reply-To: <44728@nixpkgs.nixlore.dev>
References: <44728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44728#issuecomment-411506959
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44728&attempt_id=3867dfa8-b2c3-4cb0-b079-b819b7de01ed)

Attempted: powerstat

Partial log (click to expand)
```
cp powerstat.8.gz /nix/store/fnljhd5aci710xgp016bwcskiqdqf8dl-powerstat-0.02.18/usr/share/man/man8
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fnljhd5aci710xgp016bwcskiqdqf8dl-powerstat-0.02.18
shrinking /nix/store/fnljhd5aci710xgp016bwcskiqdqf8dl-powerstat-0.02.18/bin/powerstat
gzipping man pages under /nix/store/fnljhd5aci710xgp016bwcskiqdqf8dl-powerstat-0.02.18/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fnljhd5aci710xgp016bwcskiqdqf8dl-powerstat-0.02.18/bin
patching script interpreter paths in /nix/store/fnljhd5aci710xgp016bwcskiqdqf8dl-powerstat-0.02.18
checking for references to /build in /nix/store/fnljhd5aci710xgp016bwcskiqdqf8dl-powerstat-0.02.18...
/nix/store/fnljhd5aci710xgp016bwcskiqdqf8dl-powerstat-0.02.18
```
