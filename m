From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bunny: 1.2 -> 1.3
Date: Mon, 10 Sep 2018 20:53:17 +0000
Message-ID: <46498.c420057122@nixpkgs.nixlore.dev>
In-Reply-To: <46498@nixpkgs.nixlore.dev>
References: <46498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46498#issuecomment-420057122
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46498&attempt_id=2fc379e8-7147-414a-80b1-9add7bab810e)

Attempted: bunny

Partial log (click to expand)
```
cp -r src/backend \
        "//nix/store/cg6hnzgmhnvkpjjjgypslsxp18q4y2vb-bunny-1.3/share/bunny/"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cg6hnzgmhnvkpjjjgypslsxp18q4y2vb-bunny-1.3
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cg6hnzgmhnvkpjjjgypslsxp18q4y2vb-bunny-1.3/bin
patching script interpreter paths in /nix/store/cg6hnzgmhnvkpjjjgypslsxp18q4y2vb-bunny-1.3
/nix/store/cg6hnzgmhnvkpjjjgypslsxp18q4y2vb-bunny-1.3/bin/bunny: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/cg6hnzgmhnvkpjjjgypslsxp18q4y2vb-bunny-1.3...
/nix/store/cg6hnzgmhnvkpjjjgypslsxp18q4y2vb-bunny-1.3
```
