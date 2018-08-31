From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pbrt: 2017-01-12 -> 2018-08-15; cmake 3.12 compatibility
Date: Fri, 31 Aug 2018 14:12:26 +0000
Message-ID: <45863.c417676861@nixpkgs.nixlore.dev>
In-Reply-To: <45863@nixpkgs.nixlore.dev>
References: <45863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45863#issuecomment-417676861
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45863&attempt_id=317f2cda-d1be-469b-a353-c648d30c21a1)

Attempted: pbrt

Partial log (click to expand)
```
shrinking /nix/store/bi0pch0may08sdwi9q0n3m1qyqwa0bic-pbrt-v3-2018-08-15/bin/cyhair2pbrt
shrinking /nix/store/bi0pch0may08sdwi9q0n3m1qyqwa0bic-pbrt-v3-2018-08-15/bin/obj2pbrt
shrinking /nix/store/bi0pch0may08sdwi9q0n3m1qyqwa0bic-pbrt-v3-2018-08-15/bin/imgtool
shrinking /nix/store/bi0pch0may08sdwi9q0n3m1qyqwa0bic-pbrt-v3-2018-08-15/bin/bsdftest
shrinking /nix/store/bi0pch0may08sdwi9q0n3m1qyqwa0bic-pbrt-v3-2018-08-15/bin/pbrt
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bi0pch0may08sdwi9q0n3m1qyqwa0bic-pbrt-v3-2018-08-15/lib  /nix/store/bi0pch0may08sdwi9q0n3m1qyqwa0bic-pbrt-v3-2018-08-15/bin
patching script interpreter paths in /nix/store/bi0pch0may08sdwi9q0n3m1qyqwa0bic-pbrt-v3-2018-08-15
checking for references to /build in /nix/store/bi0pch0may08sdwi9q0n3m1qyqwa0bic-pbrt-v3-2018-08-15...
/nix/store/bi0pch0may08sdwi9q0n3m1qyqwa0bic-pbrt-v3-2018-08-15
```
