From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.libmatemixer: 1.20.1 -> 1.21.0
Date: Sun, 08 Jul 2018 07:16:09 +0000
Message-ID: <43192.c403268035@nixpkgs.nixlore.dev>
In-Reply-To: <43192@nixpkgs.nixlore.dev>
References: <43192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43192#issuecomment-403268035
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43192&attempt_id=b9699871-478a-4e73-9feb-11adddc3d503)

Attempted: mate.libmatemixer

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/4fzfgpn89r4q3ynf6lcqw2kvpz8q1gnj-libmatemixer-1.21.0
shrinking /nix/store/4fzfgpn89r4q3ynf6lcqw2kvpz8q1gnj-libmatemixer-1.21.0/lib/libmatemixer/libmatemixer-alsa.so
shrinking /nix/store/4fzfgpn89r4q3ynf6lcqw2kvpz8q1gnj-libmatemixer-1.21.0/lib/libmatemixer/libmatemixer-pulse.so
shrinking /nix/store/4fzfgpn89r4q3ynf6lcqw2kvpz8q1gnj-libmatemixer-1.21.0/lib/libmatemixer/libmatemixer-null.so
shrinking /nix/store/4fzfgpn89r4q3ynf6lcqw2kvpz8q1gnj-libmatemixer-1.21.0/lib/libmatemixer.so.0.0.0
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4fzfgpn89r4q3ynf6lcqw2kvpz8q1gnj-libmatemixer-1.21.0/lib
patching script interpreter paths in /nix/store/4fzfgpn89r4q3ynf6lcqw2kvpz8q1gnj-libmatemixer-1.21.0
checking for references to /build in /nix/store/4fzfgpn89r4q3ynf6lcqw2kvpz8q1gnj-libmatemixer-1.21.0...
/nix/store/4fzfgpn89r4q3ynf6lcqw2kvpz8q1gnj-libmatemixer-1.21.0
```
