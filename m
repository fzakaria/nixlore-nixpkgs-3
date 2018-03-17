From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memcached: 1.5.5 -> 1.5.6
Date: Sat, 17 Mar 2018 05:58:47 +0000
Message-ID: <37217.c373896968@nixpkgs.nixlore.dev>
In-Reply-To: <37217@nixpkgs.nixlore.dev>
References: <37217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37217#issuecomment-373896968
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37217&attempt_id=5e7b1392-5443-4bc8-b511-5c7cdc8492f5)

Attempted: memcached

Partial log (click to expand)
```
make[1]: Leaving directory '/build/memcached-1.5.6'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0vap7j0qkhf53aczx7b0zc6kyvwr5ni0-memcached-1.5.6
shrinking /nix/store/0vap7j0qkhf53aczx7b0zc6kyvwr5ni0-memcached-1.5.6/bin/memcached
gzipping man pages under /nix/store/0vap7j0qkhf53aczx7b0zc6kyvwr5ni0-memcached-1.5.6/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/0vap7j0qkhf53aczx7b0zc6kyvwr5ni0-memcached-1.5.6/bin
patching script interpreter paths in /nix/store/0vap7j0qkhf53aczx7b0zc6kyvwr5ni0-memcached-1.5.6
checking for references to /build in /nix/store/0vap7j0qkhf53aczx7b0zc6kyvwr5ni0-memcached-1.5.6...
/nix/store/0vap7j0qkhf53aczx7b0zc6kyvwr5ni0-memcached-1.5.6
```
