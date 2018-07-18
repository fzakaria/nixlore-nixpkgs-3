From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntl: 9.11.0 -> 11.2.1
Date: Wed, 18 Jul 2018 13:31:19 +0000
Message-ID: <43679.c405931552@nixpkgs.nixlore.dev>
In-Reply-To: <43679@nixpkgs.nixlore.dev>
References: <43679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43679#issuecomment-405931552
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43679&attempt_id=e85f0d2f-7e7c-4cce-9e79-559942e07a3d)

Attempted: ntl

Partial log (click to expand)
```
more information, such as the ld(1) and ld.so(8) manual pages.
----------------------------------------------------------------------
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/k15acciycff39mifhdrar2i9q0gd0bkh-ntl-11.2.1
shrinking /nix/store/k15acciycff39mifhdrar2i9q0gd0bkh-ntl-11.2.1/lib/libntl.so.38.0.0
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k15acciycff39mifhdrar2i9q0gd0bkh-ntl-11.2.1/lib
patching script interpreter paths in /nix/store/k15acciycff39mifhdrar2i9q0gd0bkh-ntl-11.2.1
checking for references to /build in /nix/store/k15acciycff39mifhdrar2i9q0gd0bkh-ntl-11.2.1...
/nix/store/k15acciycff39mifhdrar2i9q0gd0bkh-ntl-11.2.1
```
