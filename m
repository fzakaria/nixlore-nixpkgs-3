From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.gpaste: 3.28.1 -> 3.28.2
Date: Fri, 20 Apr 2018 12:42:55 +0000
Message-ID: <39238.c383083711@nixpkgs.nixlore.dev>
In-Reply-To: <39238@nixpkgs.nixlore.dev>
References: <39238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39238#issuecomment-383083711
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39238&attempt_id=70a733bf-67f2-4e93-980a-003baee274b4)

Attempted: gnome3.gpaste

Partial log (click to expand)
```
shrinking /nix/store/qlmn9m1rmy3cxa78s46ygsn7l5wvl3kj-gpaste-3.28.2/libexec/gpaste/.gpaste-daemon-wrapped
shrinking /nix/store/qlmn9m1rmy3cxa78s46ygsn7l5wvl3kj-gpaste-3.28.2/libexec/gpaste/.gpaste-ui-wrapped
shrinking /nix/store/qlmn9m1rmy3cxa78s46ygsn7l5wvl3kj-gpaste-3.28.2/bin/.gpaste-client-wrapped
shrinking /nix/store/qlmn9m1rmy3cxa78s46ygsn7l5wvl3kj-gpaste-3.28.2/lib/libgpaste.so.11.0.1
gzipping man pages under /nix/store/qlmn9m1rmy3cxa78s46ygsn7l5wvl3kj-gpaste-3.28.2/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qlmn9m1rmy3cxa78s46ygsn7l5wvl3kj-gpaste-3.28.2/lib  /nix/store/qlmn9m1rmy3cxa78s46ygsn7l5wvl3kj-gpaste-3.28.2/libexec  /nix/store/qlmn9m1rmy3cxa78s46ygsn7l5wvl3kj-gpaste-3.28.2/bin
patching script interpreter paths in /nix/store/qlmn9m1rmy3cxa78s46ygsn7l5wvl3kj-gpaste-3.28.2
checking for references to /build in /nix/store/qlmn9m1rmy3cxa78s46ygsn7l5wvl3kj-gpaste-3.28.2...
/nix/store/qlmn9m1rmy3cxa78s46ygsn7l5wvl3kj-gpaste-3.28.2
```
