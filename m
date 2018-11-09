From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nasm: 2.13.03 -> 2.14
Date: Fri, 09 Nov 2018 14:44:11 +0000
Message-ID: <50020.c437380082@nixpkgs.nixlore.dev>
In-Reply-To: <50020@nixpkgs.nixlore.dev>
References: <50020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50020#issuecomment-437380082
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50020&attempt_id=51493146-a430-458f-b589-9f422f72b89f)

Attempted: nasm

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9rpifsi4vilmh95vvabbpy8jbnl5m6jf-nasm-2.14
shrinking /nix/store/9rpifsi4vilmh95vvabbpy8jbnl5m6jf-nasm-2.14/bin/ndisasm
shrinking /nix/store/9rpifsi4vilmh95vvabbpy8jbnl5m6jf-nasm-2.14/bin/nasm
gzipping man pages under /nix/store/9rpifsi4vilmh95vvabbpy8jbnl5m6jf-nasm-2.14/share/man/
strip is /nix/store/426i2d272x6c8j4shwl1377xj2cf1ijj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9rpifsi4vilmh95vvabbpy8jbnl5m6jf-nasm-2.14/bin
patching script interpreter paths in /nix/store/9rpifsi4vilmh95vvabbpy8jbnl5m6jf-nasm-2.14
checking for references to /build in /nix/store/9rpifsi4vilmh95vvabbpy8jbnl5m6jf-nasm-2.14...
/nix/store/9rpifsi4vilmh95vvabbpy8jbnl5m6jf-nasm-2.14
```
