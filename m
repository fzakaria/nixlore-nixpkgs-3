From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memcached: 1.5.10 -> 1.5.11
Date: Sun, 14 Oct 2018 13:00:54 +0000
Message-ID: <48400.c429624628@nixpkgs.nixlore.dev>
In-Reply-To: <48400@nixpkgs.nixlore.dev>
References: <48400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48400#issuecomment-429624628
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48400&attempt_id=ddf62f67-d201-469f-8a52-740dc7fb2e6f)

Attempted: memcached

Partial log (click to expand)
```
make[1]: Leaving directory '/build/memcached-1.5.11'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0pwm7s7xp990g2zq1cmzybmsnjff95hn-memcached-1.5.11
shrinking /nix/store/0pwm7s7xp990g2zq1cmzybmsnjff95hn-memcached-1.5.11/bin/memcached
gzipping man pages under /nix/store/0pwm7s7xp990g2zq1cmzybmsnjff95hn-memcached-1.5.11/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0pwm7s7xp990g2zq1cmzybmsnjff95hn-memcached-1.5.11/bin
patching script interpreter paths in /nix/store/0pwm7s7xp990g2zq1cmzybmsnjff95hn-memcached-1.5.11
checking for references to /build in /nix/store/0pwm7s7xp990g2zq1cmzybmsnjff95hn-memcached-1.5.11...
/nix/store/0pwm7s7xp990g2zq1cmzybmsnjff95hn-memcached-1.5.11
```
