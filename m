From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocksdb: use jemalloc 4.5.0
Date: Mon, 16 Apr 2018 14:26:28 +0000
Message-ID: <38995.c381617950@nixpkgs.nixlore.dev>
In-Reply-To: <38995@nixpkgs.nixlore.dev>
References: <38995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38995#issuecomment-381617950
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38995&attempt_id=d18e1005-3f5c-4ff8-ab44-42eaf5481060)

Attempted: jemalloc450, jemalloc

Partial log (click to expand)
```
shrinking /nix/store/x2z8lpsz1s8vnn3cavyk1k98pp0xrf25-jemalloc-4.5.0/lib/libjemalloc.so.2
gzipping man pages under /nix/store/x2z8lpsz1s8vnn3cavyk1k98pp0xrf25-jemalloc-4.5.0/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x2z8lpsz1s8vnn3cavyk1k98pp0xrf25-jemalloc-4.5.0/lib  /nix/store/x2z8lpsz1s8vnn3cavyk1k98pp0xrf25-jemalloc-4.5.0/bin
patching script interpreter paths in /nix/store/x2z8lpsz1s8vnn3cavyk1k98pp0xrf25-jemalloc-4.5.0
/nix/store/x2z8lpsz1s8vnn3cavyk1k98pp0xrf25-jemalloc-4.5.0/bin/jemalloc.sh: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/x2z8lpsz1s8vnn3cavyk1k98pp0xrf25-jemalloc-4.5.0/bin/jemalloc-config: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/x2z8lpsz1s8vnn3cavyk1k98pp0xrf25-jemalloc-4.5.0...
/nix/store/x2z8lpsz1s8vnn3cavyk1k98pp0xrf25-jemalloc-4.5.0
/nix/store/w0cz4w40nvbqa1ga8am3wgx0v734bv9n-jemalloc-5.0.1
```
