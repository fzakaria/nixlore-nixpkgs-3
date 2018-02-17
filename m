From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reflex: init at 0.2.0
Date: Sat, 17 Feb 2018 00:06:08 +0000
Message-ID: <35053.c366393998@nixpkgs.nixlore.dev>
In-Reply-To: <35053@nixpkgs.nixlore.dev>
References: <35053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35053#issuecomment-366393998
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35053&attempt_id=bd8b00f8-3df4-4088-a272-4308913e5a52)

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/iiiz9yjpq1z4pxdr8w7yxdlnc01vk35v-reflex-0.2.0-bin
checking for references to /build in /nix/store/iiiz9yjpq1z4pxdr8w7yxdlnc01vk35v-reflex-0.2.0-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/ddb1x8y18r5klmf0c2g7g6pyxs48iivl-reflex-0.2.0
strip is /nix/store/skd6ix5ipkyhxzq7naylj4digawakl4j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/ddb1x8y18r5klmf0c2g7g6pyxs48iivl-reflex-0.2.0
/nix/store/ddb1x8y18r5klmf0c2g7g6pyxs48iivl-reflex-0.2.0/share/go/src/github.com/cespare/reflex/vendor/github.com/kr/pty/mktypes.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/shjmvsnwrlg7rd8m0kzgpygqq4if312z-bash-4.4-p12/bin/bash"
/nix/store/ddb1x8y18r5klmf0c2g7g6pyxs48iivl-reflex-0.2.0/share/go/src/github.com/cespare/reflex/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/shjmvsnwrlg7rd8m0kzgpygqq4if312z-bash-4.4-p12/bin/bash"
/nix/store/ddb1x8y18r5klmf0c2g7g6pyxs48iivl-reflex-0.2.0/share/go/src/github.com/cespare/reflex/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/shjmvsnwrlg7rd8m0kzgpygqq4if312z-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/ddb1x8y18r5klmf0c2g7g6pyxs48iivl-reflex-0.2.0...
/nix/store/iiiz9yjpq1z4pxdr8w7yxdlnc01vk35v-reflex-0.2.0-bin
```
