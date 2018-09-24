From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvm7: update sanitizer patch to fix w/musl
Date: Mon, 24 Sep 2018 16:38:17 +0000
Message-ID: <47281.c424041384@nixpkgs.nixlore.dev>
In-Reply-To: <47281@nixpkgs.nixlore.dev>
References: <47281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47281#issuecomment-424041384
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47281&attempt_id=585fe916-1dec-45e3-9e20-04b1090b2018)

Attempted: libpfm

Partial log (click to expand)
```
make[1]: Leaving directory '/build/libpfm-4.10.1/docs'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xzyd1lg95jf3vxw3z5dmfwdpq0qifw9p-libpfm-4.10.1
shrinking /nix/store/xzyd1lg95jf3vxw3z5dmfwdpq0qifw9p-libpfm-4.10.1/lib/libpfm.so.4.10.1
gzipping man pages under /nix/store/xzyd1lg95jf3vxw3z5dmfwdpq0qifw9p-libpfm-4.10.1/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xzyd1lg95jf3vxw3z5dmfwdpq0qifw9p-libpfm-4.10.1/lib
patching script interpreter paths in /nix/store/xzyd1lg95jf3vxw3z5dmfwdpq0qifw9p-libpfm-4.10.1
checking for references to /build in /nix/store/xzyd1lg95jf3vxw3z5dmfwdpq0qifw9p-libpfm-4.10.1...
/nix/store/xzyd1lg95jf3vxw3z5dmfwdpq0qifw9p-libpfm-4.10.1
```
