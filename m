From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: 2018.10.29 -> 2018.11.07 (release-18.09 backport)
Date: Mon, 12 Nov 2018 11:22:58 +0000
Message-ID: <50260.c437845292@nixpkgs.nixlore.dev>
In-Reply-To: <50260@nixpkgs.nixlore.dev>
References: <50260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50260#issuecomment-437845292
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50260&attempt_id=9c400e2a-c75a-4626-8c9d-5d866105c1d9)

Attempted: youtube-dl

Partial log (click to expand)
```
Successfully installed youtube-dl-2018.11.7
/build/youtube-dl
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/673zb86rbig926ibmiiahghc56jaiyr2-python3.6-youtube-dl-2018.11.07
gzipping man pages under /nix/store/673zb86rbig926ibmiiahghc56jaiyr2-python3.6-youtube-dl-2018.11.07/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/673zb86rbig926ibmiiahghc56jaiyr2-python3.6-youtube-dl-2018.11.07/lib  /nix/store/673zb86rbig926ibmiiahghc56jaiyr2-python3.6-youtube-dl-2018.11.07/bin
patching script interpreter paths in /nix/store/673zb86rbig926ibmiiahghc56jaiyr2-python3.6-youtube-dl-2018.11.07
checking for references to /build in /nix/store/673zb86rbig926ibmiiahghc56jaiyr2-python3.6-youtube-dl-2018.11.07...
wrapping `/nix/store/673zb86rbig926ibmiiahghc56jaiyr2-python3.6-youtube-dl-2018.11.07/bin/youtube-dl'...
```
