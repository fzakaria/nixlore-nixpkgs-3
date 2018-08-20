From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mmc-utils: 2015-11-18 -> 2018-03-27
Date: Mon, 20 Aug 2018 12:48:39 +0000
Message-ID: <45378.c414304829@nixpkgs.nixlore.dev>
In-Reply-To: <45378@nixpkgs.nixlore.dev>
References: <45378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45378#issuecomment-414304829
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45378&attempt_id=8b3e9585-8a24-4118-ac5f-cd7b4b77a41d)

Attempted: mmc-utils

Partial log (click to expand)
```
install mmc /nix/store/yz50fjayrgwxmvp044vksb5g0804dh41-mmc-utils-2018-03-27/bin
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yz50fjayrgwxmvp044vksb5g0804dh41-mmc-utils-2018-03-27
shrinking /nix/store/yz50fjayrgwxmvp044vksb5g0804dh41-mmc-utils-2018-03-27/bin/mmc
gzipping man pages under /nix/store/yz50fjayrgwxmvp044vksb5g0804dh41-mmc-utils-2018-03-27/share/man/
strip is /nix/store/4md2i310zklkkl5j41yw70gcwgn4kav5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yz50fjayrgwxmvp044vksb5g0804dh41-mmc-utils-2018-03-27/bin
patching script interpreter paths in /nix/store/yz50fjayrgwxmvp044vksb5g0804dh41-mmc-utils-2018-03-27
checking for references to /build in /nix/store/yz50fjayrgwxmvp044vksb5g0804dh41-mmc-utils-2018-03-27...
/nix/store/yz50fjayrgwxmvp044vksb5g0804dh41-mmc-utils-2018-03-27
```
