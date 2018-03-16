From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alembic: 1.7.5 -> 1.7.6
Date: Fri, 16 Mar 2018 02:30:48 +0000
Message-ID: <37154.c373584559@nixpkgs.nixlore.dev>
In-Reply-To: <37154@nixpkgs.nixlore.dev>
References: <37154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37154#issuecomment-373584559
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37154&attempt_id=9001885d-0ce1-4e54-8d81-20754629f2d0)

Attempted: alembic

Partial log (click to expand)
```
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/cpw9a4nz0jnda82ilmzy4rinx61vl0gb-alembic-1.7.6
checking for references to /build in /nix/store/cpw9a4nz0jnda82ilmzy4rinx61vl0gb-alembic-1.7.6...
shrinking RPATHs of ELF executables and libraries in /nix/store/ngmb67lr1pmvy3drip97fmxbn8rsixfb-alembic-1.7.6-lib
shrinking /nix/store/ngmb67lr1pmvy3drip97fmxbn8rsixfb-alembic-1.7.6-lib/lib/libAlembic.so.1.7.6
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ngmb67lr1pmvy3drip97fmxbn8rsixfb-alembic-1.7.6-lib/lib
patching script interpreter paths in /nix/store/ngmb67lr1pmvy3drip97fmxbn8rsixfb-alembic-1.7.6-lib
checking for references to /build in /nix/store/ngmb67lr1pmvy3drip97fmxbn8rsixfb-alembic-1.7.6-lib...
/nix/store/xas69kc5dga0kwap2q6f58ykp5hb69c1-alembic-1.7.6-bin
```
