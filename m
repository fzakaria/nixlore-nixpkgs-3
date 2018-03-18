From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwup: 0.18.1 -> 1.0.0
Date: Sun, 18 Mar 2018 05:50:17 +0000
Message-ID: <37299.c373974779@nixpkgs.nixlore.dev>
In-Reply-To: <37299@nixpkgs.nixlore.dev>
References: <37299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37299#issuecomment-373974779
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37299&attempt_id=8a6ad9ae-80ff-4475-8340-de8f85724cce)

Attempted: fwup

Partial log (click to expand)
```
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/87pyr9c747w8x402cvlwlb4hkjynak4x-fwup-1.0.0
shrinking /nix/store/87pyr9c747w8x402cvlwlb4hkjynak4x-fwup-1.0.0/bin/fwup
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/87pyr9c747w8x402cvlwlb4hkjynak4x-fwup-1.0.0/bin
patching script interpreter paths in /nix/store/87pyr9c747w8x402cvlwlb4hkjynak4x-fwup-1.0.0
checking for references to /build in /nix/store/87pyr9c747w8x402cvlwlb4hkjynak4x-fwup-1.0.0...
/nix/store/87pyr9c747w8x402cvlwlb4hkjynak4x-fwup-1.0.0
```
