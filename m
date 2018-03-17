From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] datamash: 1.2 -> 1.3
Date: Sat, 17 Mar 2018 22:42:17 +0000
Message-ID: <37278.c373958255@nixpkgs.nixlore.dev>
In-Reply-To: <37278@nixpkgs.nixlore.dev>
References: <37278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37278#issuecomment-373958255
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37278&attempt_id=447873be-e762-46ed-b7a9-9e300c9a06e4)

Attempted: datamash

Partial log (click to expand)
```
make[1]: Leaving directory '/build/datamash-1.3'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jklc32li3dgxxz96plvf0lxxsswin964-datamash-1.3
shrinking /nix/store/jklc32li3dgxxz96plvf0lxxsswin964-datamash-1.3/bin/datamash
gzipping man pages under /nix/store/jklc32li3dgxxz96plvf0lxxsswin964-datamash-1.3/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/jklc32li3dgxxz96plvf0lxxsswin964-datamash-1.3/bin
patching script interpreter paths in /nix/store/jklc32li3dgxxz96plvf0lxxsswin964-datamash-1.3
checking for references to /build in /nix/store/jklc32li3dgxxz96plvf0lxxsswin964-datamash-1.3...
/nix/store/jklc32li3dgxxz96plvf0lxxsswin964-datamash-1.3
```
