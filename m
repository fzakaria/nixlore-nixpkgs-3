From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot_pigeonhole: 0.5.2 -> 0.5.3
Date: Wed, 03 Oct 2018 21:56:25 +0000
Message-ID: <47820.c426817418@nixpkgs.nixlore.dev>
In-Reply-To: <47820@nixpkgs.nixlore.dev>
References: <47820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47820#issuecomment-426817418
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47820&attempt_id=1495d5d5-d372-43d0-8912-5b8202cd9f0a)

Attempted: dovecot_pigeonhole

Partial log (click to expand)
```
shrinking /nix/store/381f23m9h9g5yd2vx8amah13ncr18wj7-dovecot-pigeonhole-0.5.3/lib/dovecot/settings/libmanagesieve_login_settings.so
shrinking /nix/store/381f23m9h9g5yd2vx8amah13ncr18wj7-dovecot-pigeonhole-0.5.3/lib/dovecot/settings/libmanagesieve_settings.so
shrinking /nix/store/381f23m9h9g5yd2vx8amah13ncr18wj7-dovecot-pigeonhole-0.5.3/lib/dovecot/settings/libpigeonhole_settings.so
shrinking /nix/store/381f23m9h9g5yd2vx8amah13ncr18wj7-dovecot-pigeonhole-0.5.3/lib/dovecot/lib90_sieve_plugin.so
shrinking /nix/store/381f23m9h9g5yd2vx8amah13ncr18wj7-dovecot-pigeonhole-0.5.3/lib/dovecot-2.3-pigeonhole/libdovecot-sieve.so.0.0.0
gzipping man pages under /nix/store/381f23m9h9g5yd2vx8amah13ncr18wj7-dovecot-pigeonhole-0.5.3/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/381f23m9h9g5yd2vx8amah13ncr18wj7-dovecot-pigeonhole-0.5.3/lib  /nix/store/381f23m9h9g5yd2vx8amah13ncr18wj7-dovecot-pigeonhole-0.5.3/libexec  /nix/store/381f23m9h9g5yd2vx8amah13ncr18wj7-dovecot-pigeonhole-0.5.3/bin
patching script interpreter paths in /nix/store/381f23m9h9g5yd2vx8amah13ncr18wj7-dovecot-pigeonhole-0.5.3
checking for references to /build in /nix/store/381f23m9h9g5yd2vx8amah13ncr18wj7-dovecot-pigeonhole-0.5.3...
```
