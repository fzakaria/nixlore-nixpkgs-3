From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memcached: 1.5.11 -> 1.5.12
Date: Fri, 09 Nov 2018 18:58:31 +0000
Message-ID: <50050.c437460341@nixpkgs.nixlore.dev>
In-Reply-To: <50050@nixpkgs.nixlore.dev>
References: <50050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50050#issuecomment-437460341
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50050&attempt_id=0ab6b2f3-0137-4ad7-a7d5-80e02a982f95)

Attempted: memcached

Partial log (click to expand)
```
make[1]: Leaving directory '/build/memcached-1.5.12'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/h9k2xx3kz8075irgjapd344p9h9r9j2y-memcached-1.5.12
shrinking /nix/store/h9k2xx3kz8075irgjapd344p9h9r9j2y-memcached-1.5.12/bin/memcached
gzipping man pages under /nix/store/h9k2xx3kz8075irgjapd344p9h9r9j2y-memcached-1.5.12/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h9k2xx3kz8075irgjapd344p9h9r9j2y-memcached-1.5.12/bin
patching script interpreter paths in /nix/store/h9k2xx3kz8075irgjapd344p9h9r9j2y-memcached-1.5.12
checking for references to /build in /nix/store/h9k2xx3kz8075irgjapd344p9h9r9j2y-memcached-1.5.12...
/nix/store/h9k2xx3kz8075irgjapd344p9h9r9j2y-memcached-1.5.12
```
