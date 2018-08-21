From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obuild: 0.1.8 -> 0.1.10
Date: Tue, 21 Aug 2018 21:24:36 +0000
Message-ID: <45444.c414826624@nixpkgs.nixlore.dev>
In-Reply-To: <45444@nixpkgs.nixlore.dev>
References: <45444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45444#issuecomment-414826624
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45444&attempt_id=6cf981e3-689b-4021-a0dc-642bd56fb0a9)

Attempted: obuild

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/aaxgk3d75b75m9qcqldvg6j62p0p9wji-obuild-0.1.10
shrinking /nix/store/aaxgk3d75b75m9qcqldvg6j62p0p9wji-obuild-0.1.10/bin/obuild-simple
shrinking /nix/store/aaxgk3d75b75m9qcqldvg6j62p0p9wji-obuild-0.1.10/bin/obuild-from-oasis
shrinking /nix/store/aaxgk3d75b75m9qcqldvg6j62p0p9wji-obuild-0.1.10/bin/obuild
/nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip is /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip
stripping (with command /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip and flags -S) in /nix/store/aaxgk3d75b75m9qcqldvg6j62p0p9wji-obuild-0.1.10/bin
patching script interpreter paths in /nix/store/aaxgk3d75b75m9qcqldvg6j62p0p9wji-obuild-0.1.10
checking for references to /build in /nix/store/aaxgk3d75b75m9qcqldvg6j62p0p9wji-obuild-0.1.10...
/nix/store/aaxgk3d75b75m9qcqldvg6j62p0p9wji-obuild-0.1.10
```
