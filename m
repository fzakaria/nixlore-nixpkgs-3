From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nasm: 2.13.02 -> 2.13.03
Date: Wed, 28 Feb 2018 07:26:50 +0000
Message-ID: <35916.c369145776@nixpkgs.nixlore.dev>
In-Reply-To: <35916@nixpkgs.nixlore.dev>
References: <35916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35916#issuecomment-369145776
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35916&attempt_id=911f42cc-642e-4004-83aa-a8b631f47e18)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/k84rm9djjh9c5imw3davbbfb8k7hmjzs-nasm-2.13.03
shrinking /nix/store/k84rm9djjh9c5imw3davbbfb8k7hmjzs-nasm-2.13.03/bin/ndisasm
shrinking /nix/store/k84rm9djjh9c5imw3davbbfb8k7hmjzs-nasm-2.13.03/bin/nasm
gzipping man pages under /nix/store/k84rm9djjh9c5imw3davbbfb8k7hmjzs-nasm-2.13.03/share/man/
strip is /nix/store/viv0il4zpdqj4p7yamwbmn2k9pb8dcnv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/k84rm9djjh9c5imw3davbbfb8k7hmjzs-nasm-2.13.03/bin
patching script interpreter paths in /nix/store/k84rm9djjh9c5imw3davbbfb8k7hmjzs-nasm-2.13.03
checking for references to /build in /nix/store/k84rm9djjh9c5imw3davbbfb8k7hmjzs-nasm-2.13.03...
/nix/store/k84rm9djjh9c5imw3davbbfb8k7hmjzs-nasm-2.13.03
```
