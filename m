From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] (18.09) postgresql: Enable systemd integration for 9.6+
Date: Tue, 27 Nov 2018 19:58:31 +0000
Message-ID: <51137.c442195831@nixpkgs.nixlore.dev>
In-Reply-To: <51137@nixpkgs.nixlore.dev>
References: <51137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51137#issuecomment-442195831
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51137&attempt_id=0c621c3a-4a22-462b-8fef-49ad1c6bc50a)

Attempted: postgresql

Partial log (click to expand)
```
/nix/store/hy2kqnk2lkx64cq9ginbrb74s0ccff9k-postgresql-9.6.11/lib/pgxs/config/install-sh: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/hy2kqnk2lkx64cq9ginbrb74s0ccff9k-postgresql-9.6.11/lib/pgxs/config/missing: interpreter directive changed from " /bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/c5w7rlv64ra2x5syrs5b1yq5kdyf9wbq-postgresql-9.6.11-lib/lib
patching script interpreter paths in /nix/store/c5w7rlv64ra2x5syrs5b1yq5kdyf9wbq-postgresql-9.6.11-lib
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/xzh6dz7fxvzj16a2z41j70i52qjv2jxh-postgresql-9.6.11-doc
gzipping man pages under /nix/store/5xjx6fd2abs7xl8ghda4xksl1c2ph3bq-postgresql-9.6.11-man/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/5xjx6fd2abs7xl8ghda4xksl1c2ph3bq-postgresql-9.6.11-man
```
