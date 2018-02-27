From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmaxminddb: 1.2.0 -> 1.3.2
Date: Tue, 27 Feb 2018 05:44:11 +0000
Message-ID: <35784.c368754635@nixpkgs.nixlore.dev>
In-Reply-To: <35784@nixpkgs.nixlore.dev>
References: <35784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35784#issuecomment-368754635
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35784&attempt_id=2c06aa39-faf2-468a-81ae-117a900c6a9e)

Partial log (click to expand)
```
make[1]: Leaving directory '/tmp/nix-build-libmaxminddb-1.3.2.drv-0/libmaxminddb-1.3.2'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/391jqg25m136cs0fv99xixc5dfn4941a-libmaxminddb-1.3.2
shrinking /nix/store/391jqg25m136cs0fv99xixc5dfn4941a-libmaxminddb-1.3.2/bin/mmdblookup
shrinking /nix/store/391jqg25m136cs0fv99xixc5dfn4941a-libmaxminddb-1.3.2/lib/libmaxminddb.so.0.0.7
gzipping man pages under /nix/store/391jqg25m136cs0fv99xixc5dfn4941a-libmaxminddb-1.3.2/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/391jqg25m136cs0fv99xixc5dfn4941a-libmaxminddb-1.3.2/lib  /nix/store/391jqg25m136cs0fv99xixc5dfn4941a-libmaxminddb-1.3.2/bin 
patching script interpreter paths in /nix/store/391jqg25m136cs0fv99xixc5dfn4941a-libmaxminddb-1.3.2
checking for references to /tmp/nix-build-libmaxminddb-1.3.2.drv-0 in /nix/store/391jqg25m136cs0fv99xixc5dfn4941a-libmaxminddb-1.3.2...
```
