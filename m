From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alembic: 1.7.6 -> 1.7.7
Date: Sun, 01 Apr 2018 00:12:46 +0000
Message-ID: <38269.c377732768@nixpkgs.nixlore.dev>
In-Reply-To: <38269@nixpkgs.nixlore.dev>
References: <38269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38269#issuecomment-377732768
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38269&attempt_id=f24e2b81-f071-46c4-9f82-79e7410ede67)

Attempted: alembic

Partial log (click to expand)
```
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/cjjh46c4fb4g2nw3b2ys82lp0bs8ka3n-alembic-1.7.7
checking for references to /build in /nix/store/cjjh46c4fb4g2nw3b2ys82lp0bs8ka3n-alembic-1.7.7...
shrinking RPATHs of ELF executables and libraries in /nix/store/ic27whc93p03qflh8r9bkvq69vmxnsk8-alembic-1.7.7-lib
shrinking /nix/store/ic27whc93p03qflh8r9bkvq69vmxnsk8-alembic-1.7.7-lib/lib/libAlembic.so.1.7.7
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ic27whc93p03qflh8r9bkvq69vmxnsk8-alembic-1.7.7-lib/lib
patching script interpreter paths in /nix/store/ic27whc93p03qflh8r9bkvq69vmxnsk8-alembic-1.7.7-lib
checking for references to /build in /nix/store/ic27whc93p03qflh8r9bkvq69vmxnsk8-alembic-1.7.7-lib...
/nix/store/hc37k11v7n1pal3b7ss5pf746838a2d6-alembic-1.7.7-bin
```
