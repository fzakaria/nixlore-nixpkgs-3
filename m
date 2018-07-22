From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acpid: 2.0.29 -> 2.0.30
Date: Sun, 22 Jul 2018 03:38:09 +0000
Message-ID: <43949.c406838689@nixpkgs.nixlore.dev>
In-Reply-To: <43949@nixpkgs.nixlore.dev>
References: <43949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43949#issuecomment-406838689
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43949&attempt_id=eba8da85-7000-4375-ba9e-b1de6d75cfcd)

Attempted: acpid

Partial log (click to expand)
```
shrinking /nix/store/jjl60m8jhn884bxg60nxpzihry13sq63-acpid-2.0.30/bin/acpi_listen
shrinking /nix/store/jjl60m8jhn884bxg60nxpzihry13sq63-acpid-2.0.30/sbin/acpid
shrinking /nix/store/jjl60m8jhn884bxg60nxpzihry13sq63-acpid-2.0.30/sbin/kacpimon
gzipping man pages under /nix/store/jjl60m8jhn884bxg60nxpzihry13sq63-acpid-2.0.30/share/man/
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jjl60m8jhn884bxg60nxpzihry13sq63-acpid-2.0.30/bin  /nix/store/jjl60m8jhn884bxg60nxpzihry13sq63-acpid-2.0.30/sbin
patching script interpreter paths in /nix/store/jjl60m8jhn884bxg60nxpzihry13sq63-acpid-2.0.30
checking for references to /build in /nix/store/jjl60m8jhn884bxg60nxpzihry13sq63-acpid-2.0.30...
moving /nix/store/jjl60m8jhn884bxg60nxpzihry13sq63-acpid-2.0.30/sbin/* to /nix/store/jjl60m8jhn884bxg60nxpzihry13sq63-acpid-2.0.30/bin
/nix/store/jjl60m8jhn884bxg60nxpzihry13sq63-acpid-2.0.30
```
