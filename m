From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dovecot: 2.3.0.1 -> 2.3.1
Date: Wed, 28 Mar 2018 15:53:27 +0000
Message-ID: <38000.c376937987@nixpkgs.nixlore.dev>
In-Reply-To: <38000@nixpkgs.nixlore.dev>
References: <38000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38000#issuecomment-376937987
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38000&attempt_id=41c86fcc-120b-4284-a3e3-99a663d83e1b)

Attempted: dovecot, dovecot_pigeonhole

Partial log (click to expand)
```
shrinking /nix/store/q6d29yr9fadp96k472mshazq566baaki-dovecot-pigeonhole-0.5.1/lib/dovecot/settings/libmanagesieve_login_settings.so
shrinking /nix/store/q6d29yr9fadp96k472mshazq566baaki-dovecot-pigeonhole-0.5.1/lib/dovecot/settings/libmanagesieve_settings.so
shrinking /nix/store/q6d29yr9fadp96k472mshazq566baaki-dovecot-pigeonhole-0.5.1/lib/dovecot/settings/libpigeonhole_settings.so
shrinking /nix/store/q6d29yr9fadp96k472mshazq566baaki-dovecot-pigeonhole-0.5.1/lib/dovecot/lib90_sieve_plugin.so
shrinking /nix/store/q6d29yr9fadp96k472mshazq566baaki-dovecot-pigeonhole-0.5.1/lib/dovecot-2.3-pigeonhole/libdovecot-sieve.so.0.0.0
gzipping man pages under /nix/store/q6d29yr9fadp96k472mshazq566baaki-dovecot-pigeonhole-0.5.1/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/q6d29yr9fadp96k472mshazq566baaki-dovecot-pigeonhole-0.5.1/lib  /nix/store/q6d29yr9fadp96k472mshazq566baaki-dovecot-pigeonhole-0.5.1/libexec  /nix/store/q6d29yr9fadp96k472mshazq566baaki-dovecot-pigeonhole-0.5.1/bin
patching script interpreter paths in /nix/store/q6d29yr9fadp96k472mshazq566baaki-dovecot-pigeonhole-0.5.1
checking for references to /tmp/nix-build-dovecot-pigeonhole-0.5.1.drv-0 in /nix/store/q6d29yr9fadp96k472mshazq566baaki-dovecot-pigeonhole-0.5.1...
```
