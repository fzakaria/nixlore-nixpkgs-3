From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libisofs: 1.4.8 -> 1.5.0
Date: Thu, 20 Sep 2018 18:52:22 +0000
Message-ID: <47032.c423293658@nixpkgs.nixlore.dev>
In-Reply-To: <47032@nixpkgs.nixlore.dev>
References: <47032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47032#issuecomment-423293658
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47032&attempt_id=ac28914e-141b-438f-a4df-7202e62d2945)

Attempted: libisofs

Partial log (click to expand)
```
 /nix/store/ck0x3a6c5g3764cdsrds5h4bgy0xmfyp-coreutils-8.29/bin/install -c -m 644 libisofs-1.pc '/nix/store/a5z134kh5i0rgxbzn6hfv2im1ykv6p15-libisofs-1.5.0/lib/pkgconfig'
make[1]: Leaving directory '/build/libisofs-1.5.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/a5z134kh5i0rgxbzn6hfv2im1ykv6p15-libisofs-1.5.0
shrinking /nix/store/a5z134kh5i0rgxbzn6hfv2im1ykv6p15-libisofs-1.5.0/lib/libisofs.so.6.86.0
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a5z134kh5i0rgxbzn6hfv2im1ykv6p15-libisofs-1.5.0/lib
patching script interpreter paths in /nix/store/a5z134kh5i0rgxbzn6hfv2im1ykv6p15-libisofs-1.5.0
checking for references to /build in /nix/store/a5z134kh5i0rgxbzn6hfv2im1ykv6p15-libisofs-1.5.0...
/nix/store/a5z134kh5i0rgxbzn6hfv2im1ykv6p15-libisofs-1.5.0
```
