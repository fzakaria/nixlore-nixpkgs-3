From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dovecot: 2.3.0.1 -> 2.3.1
Date: Wed, 28 Mar 2018 15:57:12 +0000
Message-ID: <38000.c376939316@nixpkgs.nixlore.dev>
In-Reply-To: <38000@nixpkgs.nixlore.dev>
References: <38000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38000#issuecomment-376939316
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38000&attempt_id=24c3b19c-a110-4cc3-a9ce-91cc7c5216ee)

Attempted: dovecot_pigeonhole

Partial log (click to expand)
```
shrinking /nix/store/q6d29yr9fadp96k472mshazq566baaki-dovecot-pigeonhole-0.5.1/lib/dovecot/settings/libmanagesieve_settings.so
shrinking /nix/store/q6d29yr9fadp96k472mshazq566baaki-dovecot-pigeonhole-0.5.1/lib/dovecot/settings/libmanagesieve_login_settings.so
shrinking /nix/store/q6d29yr9fadp96k472mshazq566baaki-dovecot-pigeonhole-0.5.1/libexec/dovecot/managesieve-login
shrinking /nix/store/q6d29yr9fadp96k472mshazq566baaki-dovecot-pigeonhole-0.5.1/libexec/dovecot/managesieve
gzipping man pages under /nix/store/q6d29yr9fadp96k472mshazq566baaki-dovecot-pigeonhole-0.5.1/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/q6d29yr9fadp96k472mshazq566baaki-dovecot-pigeonhole-0.5.1/lib  /nix/store/q6d29yr9fadp96k472mshazq566baaki-dovecot-pigeonhole-0.5.1/libexec  /nix/store/q6d29yr9fadp96k472mshazq566baaki-dovecot-pigeonhole-0.5.1/bin
patching script interpreter paths in /nix/store/q6d29yr9fadp96k472mshazq566baaki-dovecot-pigeonhole-0.5.1
checking for references to /build in /nix/store/q6d29yr9fadp96k472mshazq566baaki-dovecot-pigeonhole-0.5.1...
/nix/store/q6d29yr9fadp96k472mshazq566baaki-dovecot-pigeonhole-0.5.1
```
