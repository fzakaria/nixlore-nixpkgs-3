From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libupnp: enable split outputs
Date: Sat, 27 Oct 2018 17:35:34 +0000
Message-ID: <49291.c433640159@nixpkgs.nixlore.dev>
In-Reply-To: <49291@nixpkgs.nixlore.dev>
References: <49291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49291#issuecomment-433640159
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49291&attempt_id=f7a0e35a-65da-40d9-bef0-2763f11ea1f9)

Attempted: libupnp

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/h228v9k2yd5iycm3j2hn0h8b3i4wvs9l-libupnp-1.8.4-dev
checking for references to /build in /nix/store/h228v9k2yd5iycm3j2hn0h8b3i4wvs9l-libupnp-1.8.4-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/mrz19dlrbsdkwask9l32j219g5p6cnc5-libupnp-1.8.4
shrinking /nix/store/mrz19dlrbsdkwask9l32j219g5p6cnc5-libupnp-1.8.4/lib/libupnp.so.13.0.0
shrinking /nix/store/mrz19dlrbsdkwask9l32j219g5p6cnc5-libupnp-1.8.4/lib/libixml.so.10.0.1
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mrz19dlrbsdkwask9l32j219g5p6cnc5-libupnp-1.8.4/lib
patching script interpreter paths in /nix/store/mrz19dlrbsdkwask9l32j219g5p6cnc5-libupnp-1.8.4
checking for references to /build in /nix/store/mrz19dlrbsdkwask9l32j219g5p6cnc5-libupnp-1.8.4...
/nix/store/h228v9k2yd5iycm3j2hn0h8b3i4wvs9l-libupnp-1.8.4-dev
```
