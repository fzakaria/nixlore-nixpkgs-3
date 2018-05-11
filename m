From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpqxx: 6.2.2 -> 6.2.3
Date: Fri, 11 May 2018 13:25:54 +0000
Message-ID: <40343.c388362723@nixpkgs.nixlore.dev>
In-Reply-To: <40343@nixpkgs.nixlore.dev>
References: <40343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40343#issuecomment-388362723
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40343&attempt_id=c74a4886-0448-4a7e-b10e-0141fa043582)

Attempted: libpqxx

Partial log (click to expand)
```
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5j2q1r03yxn90m3m500hj087fkargk36-libpqxx-6.2.3
shrinking /nix/store/5j2q1r03yxn90m3m500hj087fkargk36-libpqxx-6.2.3/lib/libpqxx-6.2.so
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5j2q1r03yxn90m3m500hj087fkargk36-libpqxx-6.2.3/lib  /nix/store/5j2q1r03yxn90m3m500hj087fkargk36-libpqxx-6.2.3/bin
patching script interpreter paths in /nix/store/5j2q1r03yxn90m3m500hj087fkargk36-libpqxx-6.2.3
/nix/store/5j2q1r03yxn90m3m500hj087fkargk36-libpqxx-6.2.3/bin/pqxx-config: interpreter directive changed from " /bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/5j2q1r03yxn90m3m500hj087fkargk36-libpqxx-6.2.3...
```
