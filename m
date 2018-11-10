From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] help2man: 1.47.7 -> 1.47.8
Date: Sat, 10 Nov 2018 01:02:26 +0000
Message-ID: <50094.c437542233@nixpkgs.nixlore.dev>
In-Reply-To: <50094@nixpkgs.nixlore.dev>
References: <50094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50094#issuecomment-437542233
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50094&attempt_id=d834072a-614d-4a7e-ae2f-05214c954c98)

Attempted: help2man

Partial log (click to expand)
```
mkdir -p -- /nix/store/lpwcl294aygbpwn2v4k1fi1n4ix1yr44-help2man-1.47.8/share/man/ru/man1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lpwcl294aygbpwn2v4k1fi1n4ix1yr44-help2man-1.47.8
shrinking /nix/store/lpwcl294aygbpwn2v4k1fi1n4ix1yr44-help2man-1.47.8/lib/help2man/bindtextdomain.so
gzipping man pages under /nix/store/lpwcl294aygbpwn2v4k1fi1n4ix1yr44-help2man-1.47.8/share/man/
strip is /nix/store/xzn29jrdk6czmx5qai15v6hwsrxviw4c-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lpwcl294aygbpwn2v4k1fi1n4ix1yr44-help2man-1.47.8/lib  /nix/store/lpwcl294aygbpwn2v4k1fi1n4ix1yr44-help2man-1.47.8/bin
patching script interpreter paths in /nix/store/lpwcl294aygbpwn2v4k1fi1n4ix1yr44-help2man-1.47.8
checking for references to /build in /nix/store/lpwcl294aygbpwn2v4k1fi1n4ix1yr44-help2man-1.47.8...
/nix/store/lpwcl294aygbpwn2v4k1fi1n4ix1yr44-help2man-1.47.8
```
