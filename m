From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dovecot: 2.3.0.1 -> 2.3.1
Date: Wed, 28 Mar 2018 16:04:40 +0000
Message-ID: <38000.c376941926@nixpkgs.nixlore.dev>
In-Reply-To: <38000@nixpkgs.nixlore.dev>
References: <38000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38000#issuecomment-376941926
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38000&attempt_id=865fbf08-7994-48a2-8dd3-66b2dc4fbaeb)

Attempted: dovecot, dovecot_pigeonhole

Partial log (click to expand)
```
shrinking /nix/store/c7kcgz6hyrmh6zdf5a4mh5l0zxffksmg-dovecot-pigeonhole-0.5.1/lib/dovecot/lib90_sieve_plugin.so
shrinking /nix/store/c7kcgz6hyrmh6zdf5a4mh5l0zxffksmg-dovecot-pigeonhole-0.5.1/lib/dovecot/doveadm/lib10_doveadm_sieve_plugin.so
shrinking /nix/store/c7kcgz6hyrmh6zdf5a4mh5l0zxffksmg-dovecot-pigeonhole-0.5.1/lib/dovecot-2.3-pigeonhole/libdovecot-sieve.so.0.0.0
gzipping man pages under /nix/store/c7kcgz6hyrmh6zdf5a4mh5l0zxffksmg-dovecot-pigeonhole-0.5.1/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/c7kcgz6hyrmh6zdf5a4mh5l0zxffksmg-dovecot-pigeonhole-0.5.1/lib  /nix/store/c7kcgz6hyrmh6zdf5a4mh5l0zxffksmg-dovecot-pigeonhole-0.5.1/libexec  /nix/store/c7kcgz6hyrmh6zdf5a4mh5l0zxffksmg-dovecot-pigeonhole-0.5.1/bin
patching script interpreter paths in /nix/store/c7kcgz6hyrmh6zdf5a4mh5l0zxffksmg-dovecot-pigeonhole-0.5.1
checking for references to /build in /nix/store/c7kcgz6hyrmh6zdf5a4mh5l0zxffksmg-dovecot-pigeonhole-0.5.1...
/nix/store/km3l6h477gwcifrjk32zd9lxjdx4afcz-dovecot-2.3.1
/nix/store/c7kcgz6hyrmh6zdf5a4mh5l0zxffksmg-dovecot-pigeonhole-0.5.1
```
