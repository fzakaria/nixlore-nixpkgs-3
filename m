From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epoxy: 1.5.1 -> 1.5.2
Date: Sat, 22 Sep 2018 19:01:09 +0000
Message-ID: <47178.c423765923@nixpkgs.nixlore.dev>
In-Reply-To: <47178@nixpkgs.nixlore.dev>
References: <47178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47178#issuecomment-423765923
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47178&attempt_id=862bb93d-df76-494d-b123-e64ae9ec380b)

Attempted: epoxy

Partial log (click to expand)
```
strip is /nix/store/842p712rvbhidp5bzvd5q9dkjpxrnhid-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s8jrw6bfvdhwjnq6h2rvd1k897p6li52-epoxy-1.5.2/lib
patching script interpreter paths in /nix/store/s8jrw6bfvdhwjnq6h2rvd1k897p6li52-epoxy-1.5.2
checking for references to /build in /nix/store/s8jrw6bfvdhwjnq6h2rvd1k897p6li52-epoxy-1.5.2...
shrinking RPATHs of ELF executables and libraries in /nix/store/67k3f4visyiy0wq287vbwfwvan1r40lp-epoxy-1.5.2-dev
strip is /nix/store/842p712rvbhidp5bzvd5q9dkjpxrnhid-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/67k3f4visyiy0wq287vbwfwvan1r40lp-epoxy-1.5.2-dev/lib
patching script interpreter paths in /nix/store/67k3f4visyiy0wq287vbwfwvan1r40lp-epoxy-1.5.2-dev
checking for references to /build in /nix/store/67k3f4visyiy0wq287vbwfwvan1r40lp-epoxy-1.5.2-dev...
/nix/store/s8jrw6bfvdhwjnq6h2rvd1k897p6li52-epoxy-1.5.2
```
