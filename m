From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libuv: 1.19.2 -> 1.20.0
Date: Fri, 06 Apr 2018 18:24:22 +0000
Message-ID: <38520.c379336820@nixpkgs.nixlore.dev>
In-Reply-To: <38520@nixpkgs.nixlore.dev>
References: <38520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38520#issuecomment-379336820
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38520&attempt_id=c198a88c-6349-4ee0-b54b-21ec8e05e1b8)

Attempted: libuv

Partial log (click to expand)
```
 /nix/store/qrxs7sabhqcr3j9ai0j0cp58zfnny0jz-coreutils-8.29/bin/install -c -m 644 libuv.pc '/nix/store/r6j9x782s7pl6a5055icynmzk1991imw-libuv-1.20.0/lib/pkgconfig'
make[1]: Leaving directory '/tmp/nix-build-libuv-1.20.0.drv-0/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/r6j9x782s7pl6a5055icynmzk1991imw-libuv-1.20.0
shrinking /nix/store/r6j9x782s7pl6a5055icynmzk1991imw-libuv-1.20.0/lib/libuv.so.1.0.0
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/r6j9x782s7pl6a5055icynmzk1991imw-libuv-1.20.0/lib
patching script interpreter paths in /nix/store/r6j9x782s7pl6a5055icynmzk1991imw-libuv-1.20.0
checking for references to /tmp/nix-build-libuv-1.20.0.drv-0 in /nix/store/r6j9x782s7pl6a5055icynmzk1991imw-libuv-1.20.0...
/nix/store/r6j9x782s7pl6a5055icynmzk1991imw-libuv-1.20.0
```
