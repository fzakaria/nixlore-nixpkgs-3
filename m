From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssl-cert-check: init at 3.31
Date: Sat, 09 Jun 2018 01:03:48 +0000
Message-ID: <41734.c395928129@nixpkgs.nixlore.dev>
In-Reply-To: <41734@nixpkgs.nixlore.dev>
References: <41734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41734#issuecomment-395928129
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41734&attempt_id=5e109818-0376-483b-832c-2d28534b76f7)

Attempted: ssl-cert-check

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jr89apbfcglngmsih475xbrdxyxdhi5p-ssl-cert-check-3.31
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jr89apbfcglngmsih475xbrdxyxdhi5p-ssl-cert-check-3.31/bin
patching script interpreter paths in /nix/store/jr89apbfcglngmsih475xbrdxyxdhi5p-ssl-cert-check-3.31
/nix/store/jr89apbfcglngmsih475xbrdxyxdhi5p-ssl-cert-check-3.31/bin/.ssl-cert-check-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/jr89apbfcglngmsih475xbrdxyxdhi5p-ssl-cert-check-3.31...
/nix/store/jr89apbfcglngmsih475xbrdxyxdhi5p-ssl-cert-check-3.31
```
