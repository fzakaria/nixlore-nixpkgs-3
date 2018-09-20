From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorriso: 1.4.8 -> 1.5.0
Date: Thu, 20 Sep 2018 05:16:26 +0000
Message-ID: <46927.c423042883@nixpkgs.nixlore.dev>
In-Reply-To: <46927@nixpkgs.nixlore.dev>
References: <46927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46927#issuecomment-423042883
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46927&attempt_id=72c9b3e2-b8ef-41af-a6ca-e3a88d6b6d0c)

Attempted: xorriso

Partial log (click to expand)
```
make[1]: Leaving directory '/build/xorriso-1.5.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7zv3r5zghw9096ys0mz6lzhhjp6rkfza-xorriso-1.5.0
shrinking /nix/store/7zv3r5zghw9096ys0mz6lzhhjp6rkfza-xorriso-1.5.0/bin/xorriso
gzipping man pages under /nix/store/7zv3r5zghw9096ys0mz6lzhhjp6rkfza-xorriso-1.5.0/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7zv3r5zghw9096ys0mz6lzhhjp6rkfza-xorriso-1.5.0/bin
patching script interpreter paths in /nix/store/7zv3r5zghw9096ys0mz6lzhhjp6rkfza-xorriso-1.5.0
checking for references to /build in /nix/store/7zv3r5zghw9096ys0mz6lzhhjp6rkfza-xorriso-1.5.0...
/nix/store/7zv3r5zghw9096ys0mz6lzhhjp6rkfza-xorriso-1.5.0
```
