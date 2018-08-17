From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgbouncer: 1.8.1 -> 1.9.0
Date: Fri, 17 Aug 2018 02:33:30 +0000
Message-ID: <45168.c413740182@nixpkgs.nixlore.dev>
In-Reply-To: <45168@nixpkgs.nixlore.dev>
References: <45168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45168#issuecomment-413740182
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45168&attempt_id=c2883134-d519-4287-9631-2a0417384f45)

Attempted: pgbouncer

Partial log (click to expand)
```
     INSTALL  doc/pgbouncer.5 /nix/store/qqz6ybkqcm14q1740bhd4n4gv0lqyljl-pgbouncer-1.9.0/share/man/man5
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qqz6ybkqcm14q1740bhd4n4gv0lqyljl-pgbouncer-1.9.0
shrinking /nix/store/qqz6ybkqcm14q1740bhd4n4gv0lqyljl-pgbouncer-1.9.0/bin/pgbouncer
gzipping man pages under /nix/store/qqz6ybkqcm14q1740bhd4n4gv0lqyljl-pgbouncer-1.9.0/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qqz6ybkqcm14q1740bhd4n4gv0lqyljl-pgbouncer-1.9.0/bin
patching script interpreter paths in /nix/store/qqz6ybkqcm14q1740bhd4n4gv0lqyljl-pgbouncer-1.9.0
checking for references to /build in /nix/store/qqz6ybkqcm14q1740bhd4n4gv0lqyljl-pgbouncer-1.9.0...
/nix/store/qqz6ybkqcm14q1740bhd4n4gv0lqyljl-pgbouncer-1.9.0
```
