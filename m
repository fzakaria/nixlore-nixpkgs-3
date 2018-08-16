From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pprof: 2017-08-28 -> 2018-08-15
Date: Thu, 16 Aug 2018 11:49:09 +0000
Message-ID: <45112.c413518846@nixpkgs.nixlore.dev>
In-Reply-To: <45112@nixpkgs.nixlore.dev>
References: <45112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45112#issuecomment-413518846
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45112&attempt_id=4e0a0675-371f-46da-8182-07ec5d77fa93)

Attempted: pprof

Partial log (click to expand)
```
shrinking /nix/store/7cld36lig8y7n4vas9pxfjl9v5g1ws58-pprof-unstable-2018-08-15-bin/bin/sample
cannot find section .dynamic
shrinking /nix/store/7cld36lig8y7n4vas9pxfjl9v5g1ws58-pprof-unstable-2018-08-15-bin/bin/pprof
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7cld36lig8y7n4vas9pxfjl9v5g1ws58-pprof-unstable-2018-08-15-bin/bin
patching script interpreter paths in /nix/store/7cld36lig8y7n4vas9pxfjl9v5g1ws58-pprof-unstable-2018-08-15-bin
checking for references to /build in /nix/store/7cld36lig8y7n4vas9pxfjl9v5g1ws58-pprof-unstable-2018-08-15-bin...
cannot find section .dynamic
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
/nix/store/7cld36lig8y7n4vas9pxfjl9v5g1ws58-pprof-unstable-2018-08-15-bin
```
