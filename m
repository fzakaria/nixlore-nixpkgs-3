From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libndctl: 60.3 -> 61.1
Date: Thu, 28 Jun 2018 01:35:07 +0000
Message-ID: <42693.c400882726@nixpkgs.nixlore.dev>
In-Reply-To: <42693@nixpkgs.nixlore.dev>
References: <42693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42693#issuecomment-400882726
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42693&attempt_id=561dd928-edda-4db9-b4d7-41253ba64fde)

Attempted: libndctl

Partial log (click to expand)
```
gzipping man pages under /nix/store/dpgjyjjjv527ah8q8dwpcbbh5nb3ad2g-libndctl-61.1-man/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/dpgjyjjjv527ah8q8dwpcbbh5nb3ad2g-libndctl-61.1-man
checking for references to /build in /nix/store/dpgjyjjjv527ah8q8dwpcbbh5nb3ad2g-libndctl-61.1-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/0hqwl7pz51arxi8bxwmjb5p1dh9k7p9h-libndctl-61.1-dev
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0hqwl7pz51arxi8bxwmjb5p1dh9k7p9h-libndctl-61.1-dev/lib
patching script interpreter paths in /nix/store/0hqwl7pz51arxi8bxwmjb5p1dh9k7p9h-libndctl-61.1-dev
checking for references to /build in /nix/store/0hqwl7pz51arxi8bxwmjb5p1dh9k7p9h-libndctl-61.1-dev...
/nix/store/fbchv1w1396hbmij31nyjvnw3c8lf78y-libndctl-61.1
```
