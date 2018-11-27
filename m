From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gmime3: 3.2.1 -> 3.2.3
Date: Tue, 27 Nov 2018 17:54:28 +0000
Message-ID: <51125.c442154907@nixpkgs.nixlore.dev>
In-Reply-To: <51125@nixpkgs.nixlore.dev>
References: <51125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51125#issuecomment-442154907
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51125&attempt_id=02eae660-8ca8-4edc-95ed-f6644bb43ee4)

Attempted: gmime, gmime3

Partial log (click to expand)
```
shrinking /nix/store/xbm9y01l9r157xz40ap3nlspakrycszy-gmime-3.2.3/lib/libgmime-3.0.so.0.201.2
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xbm9y01l9r157xz40ap3nlspakrycszy-gmime-3.2.3/lib
patching script interpreter paths in /nix/store/xbm9y01l9r157xz40ap3nlspakrycszy-gmime-3.2.3
checking for references to /build in /nix/store/xbm9y01l9r157xz40ap3nlspakrycszy-gmime-3.2.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/ma22833chvzlyvqnnsvgwimkihdzpmbh-gmime-3.2.3-dev
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ma22833chvzlyvqnnsvgwimkihdzpmbh-gmime-3.2.3-dev/lib
patching script interpreter paths in /nix/store/ma22833chvzlyvqnnsvgwimkihdzpmbh-gmime-3.2.3-dev
checking for references to /build in /nix/store/ma22833chvzlyvqnnsvgwimkihdzpmbh-gmime-3.2.3-dev...
```
