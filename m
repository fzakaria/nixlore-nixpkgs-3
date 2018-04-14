From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lcalc: init at 1.23
Date: Sat, 14 Apr 2018 08:15:03 +0000
Message-ID: <38796.c381312572@nixpkgs.nixlore.dev>
In-Reply-To: <38796@nixpkgs.nixlore.dev>
References: <38796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38796#issuecomment-381312572
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38796&attempt_id=e82c5ee9-62a8-493c-a8a5-aa5efb13b48f)

Attempted: lcalc

Partial log (click to expand)
```
install -m 644 -t /nix/store/l28wczfq5xfxdljd0g08rn5y0m1zvyy2-lcalc-1.23/include/libLfunction ../include/*.h
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l28wczfq5xfxdljd0g08rn5y0m1zvyy2-lcalc-1.23
shrinking /nix/store/l28wczfq5xfxdljd0g08rn5y0m1zvyy2-lcalc-1.23/lib/libLfunction.so
shrinking /nix/store/l28wczfq5xfxdljd0g08rn5y0m1zvyy2-lcalc-1.23/bin/lcalc
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l28wczfq5xfxdljd0g08rn5y0m1zvyy2-lcalc-1.23/lib  /nix/store/l28wczfq5xfxdljd0g08rn5y0m1zvyy2-lcalc-1.23/bin
patching script interpreter paths in /nix/store/l28wczfq5xfxdljd0g08rn5y0m1zvyy2-lcalc-1.23
checking for references to /build in /nix/store/l28wczfq5xfxdljd0g08rn5y0m1zvyy2-lcalc-1.23...
/nix/store/l28wczfq5xfxdljd0g08rn5y0m1zvyy2-lcalc-1.23
```
