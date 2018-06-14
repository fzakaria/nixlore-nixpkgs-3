From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libuv: 1.20.2 -> 1.20.3
Date: Thu, 14 Jun 2018 11:44:13 +0000
Message-ID: <41999.c397265751@nixpkgs.nixlore.dev>
In-Reply-To: <41999@nixpkgs.nixlore.dev>
References: <41999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41999#issuecomment-397265751
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41999&attempt_id=468c9ead-f5a3-4698-af99-742071196c4a)

Attempted: libuv

Partial log (click to expand)
```
 /nix/store/x6drb9dk0wj88lspd9jm8vdcihb2bnax-coreutils-8.29/bin/install -c -m 644 libuv.pc '/nix/store/b4y0y1c7m7f5c4c1br4wj1pxf7697nrq-libuv-1.20.3/lib/pkgconfig'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/b4y0y1c7m7f5c4c1br4wj1pxf7697nrq-libuv-1.20.3
shrinking /nix/store/b4y0y1c7m7f5c4c1br4wj1pxf7697nrq-libuv-1.20.3/lib/libuv.so.1.0.0
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b4y0y1c7m7f5c4c1br4wj1pxf7697nrq-libuv-1.20.3/lib
patching script interpreter paths in /nix/store/b4y0y1c7m7f5c4c1br4wj1pxf7697nrq-libuv-1.20.3
checking for references to /build in /nix/store/b4y0y1c7m7f5c4c1br4wj1pxf7697nrq-libuv-1.20.3...
/nix/store/b4y0y1c7m7f5c4c1br4wj1pxf7697nrq-libuv-1.20.3
```
