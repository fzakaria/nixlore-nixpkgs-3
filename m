From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prettyping: init 1.0.1
Date: Wed, 05 Sep 2018 05:49:28 +0000
Message-ID: <46008.c418607162@nixpkgs.nixlore.dev>
In-Reply-To: <46008@nixpkgs.nixlore.dev>
References: <46008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46008#issuecomment-418607162
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46008&attempt_id=64a4254f-18f5-4ce9-808d-f099199642e2)

Attempted: prettyping

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hybdncbvjw1z271ndfsp4qqysjzbzw3v-prettyping-1.0.1
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hybdncbvjw1z271ndfsp4qqysjzbzw3v-prettyping-1.0.1/bin
patching script interpreter paths in /nix/store/hybdncbvjw1z271ndfsp4qqysjzbzw3v-prettyping-1.0.1
/nix/store/hybdncbvjw1z271ndfsp4qqysjzbzw3v-prettyping-1.0.1/bin/prettyping: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/hybdncbvjw1z271ndfsp4qqysjzbzw3v-prettyping-1.0.1...
/nix/store/hybdncbvjw1z271ndfsp4qqysjzbzw3v-prettyping-1.0.1
```
