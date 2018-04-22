From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] memtest86plus: fix, switch to using coreboot's branch
Date: Sun, 22 Apr 2018 17:49:17 +0000
Message-ID: <39335.c383399387@nixpkgs.nixlore.dev>
In-Reply-To: <39335@nixpkgs.nixlore.dev>
References: <39335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39335#issuecomment-383399387
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39335&attempt_id=122553f1-3506-4f97-8259-93f7692f78ae)

Attempted: memtest86plus

Partial log (click to expand)
```
as -32   -o setup.pre.o setup.pre.s
ld -z max-page-size=0x1000 -T memtest.bin.lds bootsect.pre.o setup.pre.o -b binary \
memtest_shared.bin -o memtest.bin
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/943rdxs64wdbbk4ci1gqzrgq8fdrjrqn-memtest86+-5.01+coreboot-20180113
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/943rdxs64wdbbk4ci1gqzrgq8fdrjrqn-memtest86+-5.01+coreboot-20180113
checking for references to /build in /nix/store/943rdxs64wdbbk4ci1gqzrgq8fdrjrqn-memtest86+-5.01+coreboot-20180113...
/nix/store/943rdxs64wdbbk4ci1gqzrgq8fdrjrqn-memtest86+-5.01+coreboot-20180113
```
