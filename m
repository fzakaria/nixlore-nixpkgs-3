From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libosinfo: 1.1.0 -> 1.2.0
Date: Thu, 20 Sep 2018 19:40:11 +0000
Message-ID: <47041.c423307669@nixpkgs.nixlore.dev>
In-Reply-To: <47041@nixpkgs.nixlore.dev>
References: <47041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47041#issuecomment-423307669
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47041&attempt_id=948df707-277f-4e2d-95e5-e3451174e3a9)

Attempted: libosinfo

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/7dqyrcp40hnhy3l07n0cb9rh63mv8r74-libosinfo-1.2.0-dev
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7dqyrcp40hnhy3l07n0cb9rh63mv8r74-libosinfo-1.2.0-dev/lib
patching script interpreter paths in /nix/store/7dqyrcp40hnhy3l07n0cb9rh63mv8r74-libosinfo-1.2.0-dev
checking for references to /build in /nix/store/7dqyrcp40hnhy3l07n0cb9rh63mv8r74-libosinfo-1.2.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/dn6vbgl425gd639b9zg4kbpmg2id40rf-libosinfo-1.2.0-devdoc
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/dn6vbgl425gd639b9zg4kbpmg2id40rf-libosinfo-1.2.0-devdoc
checking for references to /build in /nix/store/dn6vbgl425gd639b9zg4kbpmg2id40rf-libosinfo-1.2.0-devdoc...
/nix/store/3i0xag58i2zpf0kmiggcjsb8mfnidn1h-libosinfo-1.2.0
```
