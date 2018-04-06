From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libuv: 1.19.2 -> 1.20.0
Date: Fri, 06 Apr 2018 20:19:22 +0000
Message-ID: <38520.c379365912@nixpkgs.nixlore.dev>
In-Reply-To: <38520@nixpkgs.nixlore.dev>
References: <38520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38520#issuecomment-379365912
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38520&attempt_id=95ed2e88-836d-4f94-919a-91201e3a7dbb)

Attempted: libuv

Partial log (click to expand)
```
 /nix/store/jy9knxp7nmw80jkf932axrs1b4p9k4hi-coreutils-8.29/bin/install -c -m 644 libuv.pc '/nix/store/b5jfymvrkpmnnmciib79gj1lbyz22k92-libuv-1.20.0/lib/pkgconfig'
make[1]: Leaving directory '/tmp/nix-build-libuv-1.20.0.drv-0/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/b5jfymvrkpmnnmciib79gj1lbyz22k92-libuv-1.20.0
shrinking /nix/store/b5jfymvrkpmnnmciib79gj1lbyz22k92-libuv-1.20.0/lib/libuv.so.1.0.0
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b5jfymvrkpmnnmciib79gj1lbyz22k92-libuv-1.20.0/lib
patching script interpreter paths in /nix/store/b5jfymvrkpmnnmciib79gj1lbyz22k92-libuv-1.20.0
checking for references to /tmp/nix-build-libuv-1.20.0.drv-0 in /nix/store/b5jfymvrkpmnnmciib79gj1lbyz22k92-libuv-1.20.0...
/nix/store/b5jfymvrkpmnnmciib79gj1lbyz22k92-libuv-1.20.0
```
