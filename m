From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] datamash: 1.2 -> 1.3
Date: Sat, 17 Mar 2018 22:41:07 +0000
Message-ID: <37278.c373958195@nixpkgs.nixlore.dev>
In-Reply-To: <37278@nixpkgs.nixlore.dev>
References: <37278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37278#issuecomment-373958195
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37278&attempt_id=79c3cbeb-a734-456b-b320-97370fedc596)

Attempted: datamash

Partial log (click to expand)
```
 /nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/install -c -m 644 datamash.1 '/nix/store/a605s1spxl288321b5pr4biy06dmh40v-datamash-1.3/share/man/man1'
make[3]: Leaving directory '/private/tmp/nix-build-datamash-1.3.drv-0/datamash-1.3'
make[2]: Leaving directory '/private/tmp/nix-build-datamash-1.3.drv-0/datamash-1.3'
make[1]: Leaving directory '/private/tmp/nix-build-datamash-1.3.drv-0/datamash-1.3'
post-installation fixup
gzipping man pages under /nix/store/a605s1spxl288321b5pr4biy06dmh40v-datamash-1.3/share/man/
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/a605s1spxl288321b5pr4biy06dmh40v-datamash-1.3/bin
patching script interpreter paths in /nix/store/a605s1spxl288321b5pr4biy06dmh40v-datamash-1.3
/nix/store/a605s1spxl288321b5pr4biy06dmh40v-datamash-1.3
```
