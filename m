From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memo: 0.2 -> 0.4
Date: Thu, 17 May 2018 20:48:09 +0000
Message-ID: <40697.c390006312@nixpkgs.nixlore.dev>
In-Reply-To: <40697@nixpkgs.nixlore.dev>
References: <40697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40697#issuecomment-390006312
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40697&attempt_id=5955d475-077c-4fba-8018-8842a063f368)

Attempted: memo

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hlf64iiqsq064x4hxnl9vjqwx9q91gn2-memo-0.3
gzipping man pages under /nix/store/hlf64iiqsq064x4hxnl9vjqwx9q91gn2-memo-0.3/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hlf64iiqsq064x4hxnl9vjqwx9q91gn2-memo-0.3/bin
patching script interpreter paths in /nix/store/hlf64iiqsq064x4hxnl9vjqwx9q91gn2-memo-0.3
/nix/store/hlf64iiqsq064x4hxnl9vjqwx9q91gn2-memo-0.3/bin/memo: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/hlf64iiqsq064x4hxnl9vjqwx9q91gn2-memo-0.3...
/nix/store/hlf64iiqsq064x4hxnl9vjqwx9q91gn2-memo-0.3
```
