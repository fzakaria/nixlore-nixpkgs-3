From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] talloc: 2.1.11 -> 2.1.12
Date: Fri, 30 Mar 2018 18:16:40 +0000
Message-ID: <38141.c377587640@nixpkgs.nixlore.dev>
In-Reply-To: <38141@nixpkgs.nixlore.dev>
References: <38141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38141#issuecomment-377587640
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38141&attempt_id=c5a360fd-e90b-45b4-8823-1a13fc2247bf)

Attempted: talloc

Partial log (click to expand)
```
shrinking /nix/store/a3cbmgif0kg680rpli9clxm0qmf92b2d-talloc-2.1.12/lib/python2.7/site-packages/talloc.so
shrinking /nix/store/a3cbmgif0kg680rpli9clxm0qmf92b2d-talloc-2.1.12/lib/libpytalloc-util.so.2.1.12
shrinking /nix/store/a3cbmgif0kg680rpli9clxm0qmf92b2d-talloc-2.1.12/lib/libtalloc.so.2.1.12
shrinking /nix/store/a3cbmgif0kg680rpli9clxm0qmf92b2d-talloc-2.1.12/lib/libtalloc-compat1-2.1.12.so
gzipping man pages under /nix/store/a3cbmgif0kg680rpli9clxm0qmf92b2d-talloc-2.1.12/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/a3cbmgif0kg680rpli9clxm0qmf92b2d-talloc-2.1.12/lib
patching script interpreter paths in /nix/store/a3cbmgif0kg680rpli9clxm0qmf92b2d-talloc-2.1.12
checking for references to /build in /nix/store/a3cbmgif0kg680rpli9clxm0qmf92b2d-talloc-2.1.12...
/nix/store/a3cbmgif0kg680rpli9clxm0qmf92b2d-talloc-2.1.12
```
