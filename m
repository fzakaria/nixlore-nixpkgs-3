From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: 1.28.0 -> 1.28.1
Date: Thu, 22 Feb 2018 21:05:40 +0000
Message-ID: <35363.c367821898@nixpkgs.nixlore.dev>
In-Reply-To: <35363@nixpkgs.nixlore.dev>
References: <35363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35363#issuecomment-367821898
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35363&attempt_id=12470d91-7cbc-4933-b273-e2e16af3c6ff)

Partial log (click to expand)
```

post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/p2gffz96hgsarfaz20j3kdi9kvqvlsg1-busybox-1.28.1
shrinking /nix/store/p2gffz96hgsarfaz20j3kdi9kvqvlsg1-busybox-1.28.1/bin/busybox
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/p2gffz96hgsarfaz20j3kdi9kvqvlsg1-busybox-1.28.1/bin  /nix/store/p2gffz96hgsarfaz20j3kdi9kvqvlsg1-busybox-1.28.1/sbin
patching script interpreter paths in /nix/store/p2gffz96hgsarfaz20j3kdi9kvqvlsg1-busybox-1.28.1
checking for references to /build in /nix/store/p2gffz96hgsarfaz20j3kdi9kvqvlsg1-busybox-1.28.1...
moving /nix/store/p2gffz96hgsarfaz20j3kdi9kvqvlsg1-busybox-1.28.1/sbin/* to /nix/store/p2gffz96hgsarfaz20j3kdi9kvqvlsg1-busybox-1.28.1/bin
/nix/store/p2gffz96hgsarfaz20j3kdi9kvqvlsg1-busybox-1.28.1
```
