From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memcached: 1.5.5 -> 1.5.8
Date: Fri, 08 Jun 2018 23:18:09 +0000
Message-ID: <41727.c395917305@nixpkgs.nixlore.dev>
In-Reply-To: <41727@nixpkgs.nixlore.dev>
References: <41727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41727#issuecomment-395917305
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41727&attempt_id=0b59ebcd-fc5f-4938-953e-22194349f07a)

Attempted: memcached

Partial log (click to expand)
```
make[1]: Leaving directory '/build/memcached-1.5.8'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/91swq1dv6gm26gic245qmppzmvppapzs-memcached-1.5.8
shrinking /nix/store/91swq1dv6gm26gic245qmppzmvppapzs-memcached-1.5.8/bin/memcached
gzipping man pages under /nix/store/91swq1dv6gm26gic245qmppzmvppapzs-memcached-1.5.8/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/91swq1dv6gm26gic245qmppzmvppapzs-memcached-1.5.8/bin
patching script interpreter paths in /nix/store/91swq1dv6gm26gic245qmppzmvppapzs-memcached-1.5.8
checking for references to /build in /nix/store/91swq1dv6gm26gic245qmppzmvppapzs-memcached-1.5.8...
/nix/store/91swq1dv6gm26gic245qmppzmvppapzs-memcached-1.5.8
```
