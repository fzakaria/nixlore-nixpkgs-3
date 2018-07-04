From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.pluma: 1.21.0 -> 1.21.1
Date: Wed, 04 Jul 2018 03:10:09 +0000
Message-ID: <42966.c402350491@nixpkgs.nixlore.dev>
In-Reply-To: <42966@nixpkgs.nixlore.dev>
References: <42966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42966#issuecomment-402350491
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42966&attempt_id=105ebd5e-9ec8-40b2-adb8-d1a9c0aa8c6f)

Attempted: mate.pluma

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/43468sww388v0fc86jmg8swg6myp0fdx-pluma-1.21.1
/nix/store/43468sww388v0fc86jmg8swg6myp0fdx-pluma-1.21.1/libexec/pluma/.pluma-bugreport.sh-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/43468sww388v0fc86jmg8swg6myp0fdx-pluma-1.21.1/share/pluma/plugins/externaltools/tools/switch-c: interpreter directive changed from "/usr/bin/python" to "/nix/store/fh8z4sniyv18b4jf32f3gnn862bvwc3f-python-2.7.15/bin/python"
/nix/store/43468sww388v0fc86jmg8swg6myp0fdx-pluma-1.21.1/share/pluma/plugins/externaltools/tools/search-recursive: interpreter directive changed from "/bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/43468sww388v0fc86jmg8swg6myp0fdx-pluma-1.21.1/share/pluma/plugins/externaltools/tools/run-command: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/43468sww388v0fc86jmg8swg6myp0fdx-pluma-1.21.1/share/pluma/plugins/externaltools/tools/remove-trailing-spaces: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/43468sww388v0fc86jmg8swg6myp0fdx-pluma-1.21.1/share/pluma/plugins/externaltools/tools/open-terminal-here: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/43468sww388v0fc86jmg8swg6myp0fdx-pluma-1.21.1/share/pluma/plugins/externaltools/tools/build: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/43468sww388v0fc86jmg8swg6myp0fdx-pluma-1.21.1...
/nix/store/43468sww388v0fc86jmg8swg6myp0fdx-pluma-1.21.1
```
