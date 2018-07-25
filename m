From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgcc: Init at 7.3.0
Date: Wed, 25 Jul 2018 01:12:52 +0000
Message-ID: <44069.c407600831@nixpkgs.nixlore.dev>
In-Reply-To: <44069@nixpkgs.nixlore.dev>
References: <44069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44069#issuecomment-407600831
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44069&attempt_id=83c267ab-bf17-48fb-96de-06c513d89035)

Attempted: libgcc, libstdcxx5

Partial log (click to expand)
```
wrong ELF type
wrong ELF type
wrong ELF type
moving /nix/store/7ygs85qm585fvb9603anw8w8afmpp29w-libgcc-7.3.0/lib64/* to /nix/store/7ygs85qm585fvb9603anw8w8afmpp29w-libgcc-7.3.0/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/vhk0vfsrnqplb5vfwrvj8l45qpz1sqn8-libgcc-7.3.0-dev
strip is /nix/store/a3nk8z2i7m7wa3jdckgv710n7j3yx4b5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vhk0vfsrnqplb5vfwrvj8l45qpz1sqn8-libgcc-7.3.0-dev/lib
patching script interpreter paths in /nix/store/vhk0vfsrnqplb5vfwrvj8l45qpz1sqn8-libgcc-7.3.0-dev
checking for references to /build in /nix/store/vhk0vfsrnqplb5vfwrvj8l45qpz1sqn8-libgcc-7.3.0-dev...
error: build of '/nix/store/iyrpsk0chsg8jzrf6q6s2gp3l52f7gkg-libstdc++5-3.3.6.drv' failed
```
