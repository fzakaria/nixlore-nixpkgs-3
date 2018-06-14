From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libuv: 1.20.2 -> 1.20.3
Date: Thu, 14 Jun 2018 13:25:21 +0000
Message-ID: <41999.c397294920@nixpkgs.nixlore.dev>
In-Reply-To: <41999@nixpkgs.nixlore.dev>
References: <41999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41999#issuecomment-397294920
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41999&attempt_id=85e0530f-3f6a-4807-b1d9-9849c9aeb5d7)

Attempted: libuv

Partial log (click to expand)
```
 /nix/store/aakxm64qycs3m71akmbbdy4sjill8jza-coreutils-8.29/bin/install -c -m 644 libuv.pc '/nix/store/2f44li9zzspjhmcsq5p3vv5v8k90g1l0-libuv-1.20.3/lib/pkgconfig'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2f44li9zzspjhmcsq5p3vv5v8k90g1l0-libuv-1.20.3
shrinking /nix/store/2f44li9zzspjhmcsq5p3vv5v8k90g1l0-libuv-1.20.3/lib/libuv.so.1.0.0
strip is /nix/store/9izld2rdcq40lvlf6vjvyf2ps9vsn6bp-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2f44li9zzspjhmcsq5p3vv5v8k90g1l0-libuv-1.20.3/lib
patching script interpreter paths in /nix/store/2f44li9zzspjhmcsq5p3vv5v8k90g1l0-libuv-1.20.3
checking for references to /build in /nix/store/2f44li9zzspjhmcsq5p3vv5v8k90g1l0-libuv-1.20.3...
/nix/store/2f44li9zzspjhmcsq5p3vv5v8k90g1l0-libuv-1.20.3
```
