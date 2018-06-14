From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iproute: 4.16.0 -> 4.17.0
Date: Thu, 14 Jun 2018 14:55:40 +0000
Message-ID: <42009.c397325437@nixpkgs.nixlore.dev>
In-Reply-To: <42009@nixpkgs.nixlore.dev>
References: <42009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42009#issuecomment-397325437
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42009&attempt_id=ccfe9c8b-2a5d-49f2-8b31-2455707eea7f)

Attempted: iproute

Partial log (click to expand)
```
shrinking /nix/store/h9csrq0hdg1b2v1gflf0m94gqdb6mpxf-iproute2-4.17.0/sbin/nstat
shrinking /nix/store/h9csrq0hdg1b2v1gflf0m94gqdb6mpxf-iproute2-4.17.0/sbin/tc
shrinking /nix/store/h9csrq0hdg1b2v1gflf0m94gqdb6mpxf-iproute2-4.17.0/sbin/rtmon
gzipping man pages under /nix/store/h9csrq0hdg1b2v1gflf0m94gqdb6mpxf-iproute2-4.17.0/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h9csrq0hdg1b2v1gflf0m94gqdb6mpxf-iproute2-4.17.0/lib  /nix/store/h9csrq0hdg1b2v1gflf0m94gqdb6mpxf-iproute2-4.17.0/sbin
patching script interpreter paths in /nix/store/h9csrq0hdg1b2v1gflf0m94gqdb6mpxf-iproute2-4.17.0
checking for references to /build in /nix/store/h9csrq0hdg1b2v1gflf0m94gqdb6mpxf-iproute2-4.17.0...
moving /nix/store/h9csrq0hdg1b2v1gflf0m94gqdb6mpxf-iproute2-4.17.0/sbin/* to /nix/store/h9csrq0hdg1b2v1gflf0m94gqdb6mpxf-iproute2-4.17.0/bin
/nix/store/h9csrq0hdg1b2v1gflf0m94gqdb6mpxf-iproute2-4.17.0
```
