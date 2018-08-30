From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rpcbind: 0.2.4 -> 1.2.5
Date: Thu, 30 Aug 2018 22:18:52 +0000
Message-ID: <45154.c417485643@nixpkgs.nixlore.dev>
In-Reply-To: <45154@nixpkgs.nixlore.dev>
References: <45154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45154#issuecomment-417485643
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45154&attempt_id=773ddf96-8e59-49d7-9d29-5ace6889b745)

Attempted: rpcbind

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/aihsyvsvjn5hpyzn4v4ikwy3wvazhycz-rpcbind-1.2.5
shrinking /nix/store/aihsyvsvjn5hpyzn4v4ikwy3wvazhycz-rpcbind-1.2.5/sbin/rpcbind
shrinking /nix/store/aihsyvsvjn5hpyzn4v4ikwy3wvazhycz-rpcbind-1.2.5/bin/rpcinfo
gzipping man pages under /nix/store/aihsyvsvjn5hpyzn4v4ikwy3wvazhycz-rpcbind-1.2.5/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/aihsyvsvjn5hpyzn4v4ikwy3wvazhycz-rpcbind-1.2.5/bin  /nix/store/aihsyvsvjn5hpyzn4v4ikwy3wvazhycz-rpcbind-1.2.5/sbin
patching script interpreter paths in /nix/store/aihsyvsvjn5hpyzn4v4ikwy3wvazhycz-rpcbind-1.2.5
checking for references to /build in /nix/store/aihsyvsvjn5hpyzn4v4ikwy3wvazhycz-rpcbind-1.2.5...
moving /nix/store/aihsyvsvjn5hpyzn4v4ikwy3wvazhycz-rpcbind-1.2.5/sbin/* to /nix/store/aihsyvsvjn5hpyzn4v4ikwy3wvazhycz-rpcbind-1.2.5/bin
/nix/store/aihsyvsvjn5hpyzn4v4ikwy3wvazhycz-rpcbind-1.2.5
```
