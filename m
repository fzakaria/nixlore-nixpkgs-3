From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memcached: 1.5.9 -> 1.5.10
Date: Fri, 17 Aug 2018 05:50:46 +0000
Message-ID: <45190.c413764622@nixpkgs.nixlore.dev>
In-Reply-To: <45190@nixpkgs.nixlore.dev>
References: <45190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45190#issuecomment-413764622
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45190&attempt_id=dd80adf3-926e-42b2-b6fb-1119f916c6bc)

Attempted: memcached

Partial log (click to expand)
```
make[1]: Leaving directory '/build/memcached-1.5.10'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jm8ljs1shmp2890425yrdwifm82z3q51-memcached-1.5.10
shrinking /nix/store/jm8ljs1shmp2890425yrdwifm82z3q51-memcached-1.5.10/bin/memcached
gzipping man pages under /nix/store/jm8ljs1shmp2890425yrdwifm82z3q51-memcached-1.5.10/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jm8ljs1shmp2890425yrdwifm82z3q51-memcached-1.5.10/bin
patching script interpreter paths in /nix/store/jm8ljs1shmp2890425yrdwifm82z3q51-memcached-1.5.10
checking for references to /build in /nix/store/jm8ljs1shmp2890425yrdwifm82z3q51-memcached-1.5.10...
/nix/store/jm8ljs1shmp2890425yrdwifm82z3q51-memcached-1.5.10
```
