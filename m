From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot_pigeonhole: 0.4.21 -> 0.5.0.1
Date: Wed, 31 Jan 2018 13:15:58 +0000
Message-ID: <34449.r92916250@nixpkgs.nixlore.dev>
In-Reply-To: <34449@nixpkgs.nixlore.dev>
References: <34449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34449#pullrequestreview-92916250
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34449)

Partial log (click to expand)
```
shrinking /nix/store/7b0i2r363v4z3fn0khi3pixn5476lfhn-dovecot-pigeonhole-0.5.0.1/lib/dovecot/sieve/lib90_sieve_extprograms_plugin.so
shrinking /nix/store/7b0i2r363v4z3fn0khi3pixn5476lfhn-dovecot-pigeonhole-0.5.0.1/lib/dovecot/lib90_sieve_plugin.so
shrinking /nix/store/7b0i2r363v4z3fn0khi3pixn5476lfhn-dovecot-pigeonhole-0.5.0.1/lib/dovecot/doveadm/lib10_doveadm_sieve_plugin.so
shrinking /nix/store/7b0i2r363v4z3fn0khi3pixn5476lfhn-dovecot-pigeonhole-0.5.0.1/lib/dovecot-2.3-pigeonhole/libdovecot-sieve.so.0.0.0
gzipping man pages under /nix/store/7b0i2r363v4z3fn0khi3pixn5476lfhn-dovecot-pigeonhole-0.5.0.1/share/man/
strip is /nix/store/jwz859pxqj7sl2dbwvmxkx68jp774izb-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7b0i2r363v4z3fn0khi3pixn5476lfhn-dovecot-pigeonhole-0.5.0.1/lib  /nix/store/7b0i2r363v4z3fn0khi3pixn5476lfhn-dovecot-pigeonhole-0.5.0.1/libexec  /nix/store/7b0i2r363v4z3fn0khi3pixn5476lfhn-dovecot-pigeonhole-0.5.0.1/bin
patching script interpreter paths in /nix/store/7b0i2r363v4z3fn0khi3pixn5476lfhn-dovecot-pigeonhole-0.5.0.1
checking for references to /build in /nix/store/7b0i2r363v4z3fn0khi3pixn5476lfhn-dovecot-pigeonhole-0.5.0.1...
/nix/store/7b0i2r363v4z3fn0khi3pixn5476lfhn-dovecot-pigeonhole-0.5.0.1
```
