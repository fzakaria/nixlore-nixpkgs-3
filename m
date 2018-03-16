From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alembic: 1.7.5 -> 1.7.6
Date: Fri, 16 Mar 2018 02:24:46 +0000
Message-ID: <37154.c373583635@nixpkgs.nixlore.dev>
In-Reply-To: <37154@nixpkgs.nixlore.dev>
References: <37154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37154#issuecomment-373583635
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37154&attempt_id=a934bb02-d35f-40fd-92c7-01164f20e92d)

Attempted: alembic

Partial log (click to expand)
```
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/kw95wdrzpxg9rwbawvjvsw5wifqvgzkw-alembic-1.7.6
checking for references to /build in /nix/store/kw95wdrzpxg9rwbawvjvsw5wifqvgzkw-alembic-1.7.6...
shrinking RPATHs of ELF executables and libraries in /nix/store/h3jjh1l3w0r4fmnhn8jmwkimg9p5z91w-alembic-1.7.6-lib
shrinking /nix/store/h3jjh1l3w0r4fmnhn8jmwkimg9p5z91w-alembic-1.7.6-lib/lib/libAlembic.so.1.7.6
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/h3jjh1l3w0r4fmnhn8jmwkimg9p5z91w-alembic-1.7.6-lib/lib
patching script interpreter paths in /nix/store/h3jjh1l3w0r4fmnhn8jmwkimg9p5z91w-alembic-1.7.6-lib
checking for references to /build in /nix/store/h3jjh1l3w0r4fmnhn8jmwkimg9p5z91w-alembic-1.7.6-lib...
/nix/store/lq17m55g4javshd8v5qlw3mmcpcy6zc4-alembic-1.7.6-bin
```
