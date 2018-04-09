From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testssl: 2.9.5-3 -> 2.9.5-4
Date: Mon, 09 Apr 2018 18:12:24 +0000
Message-ID: <38654.c379843854@nixpkgs.nixlore.dev>
In-Reply-To: <38654@nixpkgs.nixlore.dev>
References: <38654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38654#issuecomment-379843854
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38654&attempt_id=98fac743-f0d5-4c58-8372-f4f74200c534)

Attempted: testssl

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fai7dix91qb9gw6fccmlm28v0a3z1qv4-testssl.sh-2.9.5-4
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/fai7dix91qb9gw6fccmlm28v0a3z1qv4-testssl.sh-2.9.5-4/bin
patching script interpreter paths in /nix/store/fai7dix91qb9gw6fccmlm28v0a3z1qv4-testssl.sh-2.9.5-4
/nix/store/fai7dix91qb9gw6fccmlm28v0a3z1qv4-testssl.sh-2.9.5-4/bin/testssl.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/fai7dix91qb9gw6fccmlm28v0a3z1qv4-testssl.sh-2.9.5-4...
/nix/store/fai7dix91qb9gw6fccmlm28v0a3z1qv4-testssl.sh-2.9.5-4
```
