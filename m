From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptoverif: 1.22 -> 1.28
Date: Mon, 26 Feb 2018 02:33:52 +0000
Message-ID: <35596.c368373325@nixpkgs.nixlore.dev>
In-Reply-To: <35596@nixpkgs.nixlore.dev>
References: <35596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35596#issuecomment-368373325
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35596&attempt_id=01ef0bfa-a865-4458-8545-f4eac68756b1)

Partial log (click to expand)
```
Use String.uppercase_ascii instead.
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wi4a6f9sywwl5yjc2lryxzvffidjc06z-cryptoverif-1.28
shrinking /nix/store/wi4a6f9sywwl5yjc2lryxzvffidjc06z-cryptoverif-1.28/bin/cryptoverif
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/wi4a6f9sywwl5yjc2lryxzvffidjc06z-cryptoverif-1.28/libexec  /nix/store/wi4a6f9sywwl5yjc2lryxzvffidjc06z-cryptoverif-1.28/bin
patching script interpreter paths in /nix/store/wi4a6f9sywwl5yjc2lryxzvffidjc06z-cryptoverif-1.28
checking for references to /build in /nix/store/wi4a6f9sywwl5yjc2lryxzvffidjc06z-cryptoverif-1.28...
/nix/store/wi4a6f9sywwl5yjc2lryxzvffidjc06z-cryptoverif-1.28
```
