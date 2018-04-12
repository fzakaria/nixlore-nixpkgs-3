From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babl: 0.1.44 -> 0.1.46
Date: Thu, 12 Apr 2018 16:59:47 +0000
Message-ID: <38862.c380875578@nixpkgs.nixlore.dev>
In-Reply-To: <38862@nixpkgs.nixlore.dev>
References: <38862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38862#issuecomment-380875578
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38862&attempt_id=2e258e38-2b53-4eb9-86a7-afb8cbcdf09d)

Attempted: babl

Partial log (click to expand)
```
shrinking /nix/store/0vz1rwagdv59bj9pn9mq474mbmhkf5y9-babl-0.1.46/lib/babl-0.1/CIE.so
shrinking /nix/store/0vz1rwagdv59bj9pn9mq474mbmhkf5y9-babl-0.1.46/lib/babl-0.1/cairo.so
shrinking /nix/store/0vz1rwagdv59bj9pn9mq474mbmhkf5y9-babl-0.1.46/lib/babl-0.1/u32.so
shrinking /nix/store/0vz1rwagdv59bj9pn9mq474mbmhkf5y9-babl-0.1.46/lib/babl-0.1/u16.so
shrinking /nix/store/0vz1rwagdv59bj9pn9mq474mbmhkf5y9-babl-0.1.46/lib/libbabl-0.1.so.0.145.1
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0vz1rwagdv59bj9pn9mq474mbmhkf5y9-babl-0.1.46/lib
patching script interpreter paths in /nix/store/0vz1rwagdv59bj9pn9mq474mbmhkf5y9-babl-0.1.46
checking for references to /build in /nix/store/0vz1rwagdv59bj9pn9mq474mbmhkf5y9-babl-0.1.46...
/nix/store/0vz1rwagdv59bj9pn9mq474mbmhkf5y9-babl-0.1.46
```
