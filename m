From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cht-sh: init at unstable-2018-11-02
Date: Fri, 30 Nov 2018 21:55:40 +0000
Message-ID: <51236.c443351563@nixpkgs.nixlore.dev>
In-Reply-To: <51236@nixpkgs.nixlore.dev>
References: <51236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51236#issuecomment-443351563
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51236&attempt_id=15d1615e-e796-42c2-a21c-e34397ba1dc0)

Attempted: cht-sh

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kkcm0wm8xqmv9d1yp8am3n4adrv0bhpm-cht.sh-unstable-2018-11-02
strip is /nix/store/bbla06nbjnpi55x9b3zm945vq1mf5fbh-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kkcm0wm8xqmv9d1yp8am3n4adrv0bhpm-cht.sh-unstable-2018-11-02/bin
patching script interpreter paths in /nix/store/kkcm0wm8xqmv9d1yp8am3n4adrv0bhpm-cht.sh-unstable-2018-11-02
/nix/store/kkcm0wm8xqmv9d1yp8am3n4adrv0bhpm-cht.sh-unstable-2018-11-02/bin/.cht.sh-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/bsb6596kk4fp20hyl9yl55xwv1ax4b6s-bash-4.4-p23/bin/sh"
checking for references to /build/ in /nix/store/kkcm0wm8xqmv9d1yp8am3n4adrv0bhpm-cht.sh-unstable-2018-11-02...
/nix/store/kkcm0wm8xqmv9d1yp8am3n4adrv0bhpm-cht.sh-unstable-2018-11-02
```
