From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uriparser: Enable cross-compilation
Date: Fri, 23 Nov 2018 09:52:34 +0000
Message-ID: <50937.c441196365@nixpkgs.nixlore.dev>
In-Reply-To: <50937@nixpkgs.nixlore.dev>
References: <50937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50937#issuecomment-441196365
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50937&attempt_id=0ad20c00-00a4-42dc-965f-f73446e52c6b)

Attempted: pkgsCross.aarch64-multiplatform.uriparser

Partial log (click to expand)
```
make[1]: Leaving directory '/build/uriparser-0.9.0/doc'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rhg1ym1cmxxsvh0si102p8rvyp462bnw-uriparser-0.9.0-aarch64-unknown-linux-gnu
shrinking /nix/store/rhg1ym1cmxxsvh0si102p8rvyp462bnw-uriparser-0.9.0-aarch64-unknown-linux-gnu/bin/uriparse
shrinking /nix/store/rhg1ym1cmxxsvh0si102p8rvyp462bnw-uriparser-0.9.0-aarch64-unknown-linux-gnu/lib/liburiparser.so.1.0.23
aarch64-unknown-linux-gnu-strip is /nix/store/spkgb1j8yhnj1k6hqvqd4plbh7p39a1a-aarch64-unknown-linux-gnu-binutils-2.30/bin/aarch64-unknown-linux-gnu-strip
stripping (with command aarch64-unknown-linux-gnu-strip and flags -S) in /nix/store/rhg1ym1cmxxsvh0si102p8rvyp462bnw-uriparser-0.9.0-aarch64-unknown-linux-gnu/lib  /nix/store/rhg1ym1cmxxsvh0si102p8rvyp462bnw-uriparser-0.9.0-aarch64-unknown-linux-gnu/bin
patching script interpreter paths in /nix/store/rhg1ym1cmxxsvh0si102p8rvyp462bnw-uriparser-0.9.0-aarch64-unknown-linux-gnu
checking for references to /build in /nix/store/rhg1ym1cmxxsvh0si102p8rvyp462bnw-uriparser-0.9.0-aarch64-unknown-linux-gnu...
/nix/store/rhg1ym1cmxxsvh0si102p8rvyp462bnw-uriparser-0.9.0-aarch64-unknown-linux-gnu
```
