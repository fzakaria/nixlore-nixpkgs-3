From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnftnl: 1.0.9 -> 1.1.0
Date: Wed, 02 May 2018 22:09:04 +0000
Message-ID: <39880.c386137038@nixpkgs.nixlore.dev>
In-Reply-To: <39880@nixpkgs.nixlore.dev>
References: <39880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39880#issuecomment-386137038
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39880&attempt_id=dd94377b-374b-4d7f-87f8-c91d0a419210)

Attempted: libnftnl

Partial log (click to expand)
```
 /nix/store/xn9ll7hz0nikz556iwj8kqnfgklvgcp6-coreutils-8.29/bin/install -c -m 644 libnftnl.pc '/nix/store/dxw5k6n219lj0g5v2fag7dbg6gh6m1qm-libnftnl-1.1.0/lib/pkgconfig'
make[2]: Leaving directory '/build/libnftnl-1.1.0'
make[1]: Leaving directory '/build/libnftnl-1.1.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dxw5k6n219lj0g5v2fag7dbg6gh6m1qm-libnftnl-1.1.0
shrinking /nix/store/dxw5k6n219lj0g5v2fag7dbg6gh6m1qm-libnftnl-1.1.0/lib/libnftnl.so.7.2.0
strip is /nix/store/33a7q61ava6s0i9vfg7j51fsaa1nbkn1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dxw5k6n219lj0g5v2fag7dbg6gh6m1qm-libnftnl-1.1.0/lib
patching script interpreter paths in /nix/store/dxw5k6n219lj0g5v2fag7dbg6gh6m1qm-libnftnl-1.1.0
checking for references to /build in /nix/store/dxw5k6n219lj0g5v2fag7dbg6gh6m1qm-libnftnl-1.1.0...
```
