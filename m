From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libupnp: 1.8.3 -> 1.8.4
Date: Sat, 27 Oct 2018 14:40:36 +0000
Message-ID: <49268.c433626349@nixpkgs.nixlore.dev>
In-Reply-To: <49268@nixpkgs.nixlore.dev>
References: <49268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49268#issuecomment-433626349
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49268&attempt_id=256ac5fa-b0e3-498b-a8b1-df3cfc3dbba9)

Attempted: libupnp

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/in5nf2mggq4l4z2pd22h6xz3dbwr77g0-libupnp-1.8.4
shrinking /nix/store/in5nf2mggq4l4z2pd22h6xz3dbwr77g0-libupnp-1.8.4/lib/libupnp.so.13.0.0
shrinking /nix/store/in5nf2mggq4l4z2pd22h6xz3dbwr77g0-libupnp-1.8.4/lib/libixml.so.10.0.1
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/in5nf2mggq4l4z2pd22h6xz3dbwr77g0-libupnp-1.8.4/lib
patching script interpreter paths in /nix/store/in5nf2mggq4l4z2pd22h6xz3dbwr77g0-libupnp-1.8.4
checking for references to /build in /nix/store/in5nf2mggq4l4z2pd22h6xz3dbwr77g0-libupnp-1.8.4...
/nix/store/in5nf2mggq4l4z2pd22h6xz3dbwr77g0-libupnp-1.8.4
```
