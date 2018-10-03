From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] help2man: 1.47.6 -> 1.47.7
Date: Wed, 03 Oct 2018 18:45:55 +0000
Message-ID: <47790.c426752759@nixpkgs.nixlore.dev>
In-Reply-To: <47790@nixpkgs.nixlore.dev>
References: <47790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47790#issuecomment-426752759
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47790&attempt_id=dbea8bc3-5f3f-4247-bfc0-32c5e1508bb2)

Attempted: help2man

Partial log (click to expand)
```
mkdir -p -- /nix/store/zq1ck59zq5z5hgjficx1fb5b5xrji40c-help2man-1.47.7/share/man/ru/man1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zq1ck59zq5z5hgjficx1fb5b5xrji40c-help2man-1.47.7
shrinking /nix/store/zq1ck59zq5z5hgjficx1fb5b5xrji40c-help2man-1.47.7/lib/help2man/bindtextdomain.so
gzipping man pages under /nix/store/zq1ck59zq5z5hgjficx1fb5b5xrji40c-help2man-1.47.7/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zq1ck59zq5z5hgjficx1fb5b5xrji40c-help2man-1.47.7/lib  /nix/store/zq1ck59zq5z5hgjficx1fb5b5xrji40c-help2man-1.47.7/bin
patching script interpreter paths in /nix/store/zq1ck59zq5z5hgjficx1fb5b5xrji40c-help2man-1.47.7
checking for references to /build in /nix/store/zq1ck59zq5z5hgjficx1fb5b5xrji40c-help2man-1.47.7...
/nix/store/zq1ck59zq5z5hgjficx1fb5b5xrji40c-help2man-1.47.7
```
