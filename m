From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtomcrypt: 1.18.0 -> 1.18.1
Date: Tue, 27 Feb 2018 06:15:06 +0000
Message-ID: <35809.c368759482@nixpkgs.nixlore.dev>
In-Reply-To: <35809@nixpkgs.nixlore.dev>
References: <35809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35809#issuecomment-368759482
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35809&attempt_id=0d6f1db9-a714-4419-abcb-4c32b690cb5e)

Partial log (click to expand)
```
install -p -d /nix/store/s0gf8zjq9agv09wf3hcxdv11qab7ljqw-libtomcrypt-1.18.1/lib/pkgconfig
install -p -m 644 libtomcrypt.pc /nix/store/s0gf8zjq9agv09wf3hcxdv11qab7ljqw-libtomcrypt-1.18.1/lib/pkgconfig/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/s0gf8zjq9agv09wf3hcxdv11qab7ljqw-libtomcrypt-1.18.1
shrinking /nix/store/s0gf8zjq9agv09wf3hcxdv11qab7ljqw-libtomcrypt-1.18.1/lib/libtomcrypt.so.1.0.1
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/s0gf8zjq9agv09wf3hcxdv11qab7ljqw-libtomcrypt-1.18.1/lib
patching script interpreter paths in /nix/store/s0gf8zjq9agv09wf3hcxdv11qab7ljqw-libtomcrypt-1.18.1
checking for references to /build in /nix/store/s0gf8zjq9agv09wf3hcxdv11qab7ljqw-libtomcrypt-1.18.1...
/nix/store/s0gf8zjq9agv09wf3hcxdv11qab7ljqw-libtomcrypt-1.18.1
```
