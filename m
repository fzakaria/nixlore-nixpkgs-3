From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsass: 3.5.1 -> 3.5.2
Date: Sat, 31 Mar 2018 12:47:38 +0000
Message-ID: <38214.c377690728@nixpkgs.nixlore.dev>
In-Reply-To: <38214@nixpkgs.nixlore.dev>
References: <38214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38214#issuecomment-377690728
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38214&attempt_id=0de7a2ca-4fed-4edf-aead-75c4d987073f)

Attempted: libsass

Partial log (click to expand)
```
make[2]: Leaving directory '/build/libsass-3.5.2'
make[1]: Leaving directory '/build/libsass-3.5.2'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nmrdgaid01pxdciii293qs8pj79a0jm1-libsass-3.5.2
shrinking /nix/store/nmrdgaid01pxdciii293qs8pj79a0jm1-libsass-3.5.2/lib/libsass.so.1.0.0
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/nmrdgaid01pxdciii293qs8pj79a0jm1-libsass-3.5.2/lib
patching script interpreter paths in /nix/store/nmrdgaid01pxdciii293qs8pj79a0jm1-libsass-3.5.2
checking for references to /build in /nix/store/nmrdgaid01pxdciii293qs8pj79a0jm1-libsass-3.5.2...
/nix/store/nmrdgaid01pxdciii293qs8pj79a0jm1-libsass-3.5.2
```
