From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: Disable parallel building
Date: Mon, 26 Nov 2018 21:52:22 +0000
Message-ID: <51082.c441812851@nixpkgs.nixlore.dev>
In-Reply-To: <51082@nixpkgs.nixlore.dev>
References: <51082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51082#issuecomment-441812851
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51082&attempt_id=0a9f63f0-4c51-4ec6-bf6a-bf1bbc0dd09a)

Attempted: valgrind

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/qwzyvzn728za7ais2hg0pp75k0rbpbz1-valgrind-3.14.0-man
gzipping man pages under /nix/store/qwzyvzn728za7ais2hg0pp75k0rbpbz1-valgrind-3.14.0-man/share/man/
patching script interpreter paths in /nix/store/qwzyvzn728za7ais2hg0pp75k0rbpbz1-valgrind-3.14.0-man
checking for references to /build/ in /nix/store/qwzyvzn728za7ais2hg0pp75k0rbpbz1-valgrind-3.14.0-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/rcbswfn0in1gs45wdmh32l6p74rzq91h-valgrind-3.14.0-doc
patching script interpreter paths in /nix/store/rcbswfn0in1gs45wdmh32l6p74rzq91h-valgrind-3.14.0-doc
checking for references to /build/ in /nix/store/rcbswfn0in1gs45wdmh32l6p74rzq91h-valgrind-3.14.0-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/1f4ah7bi0rz5hmcmz9wzr3v4f3b7hwih-valgrind-3.14.0-debug
patching script interpreter paths in /nix/store/1f4ah7bi0rz5hmcmz9wzr3v4f3b7hwih-valgrind-3.14.0-debug
checking for references to /build/ in /nix/store/1f4ah7bi0rz5hmcmz9wzr3v4f3b7hwih-valgrind-3.14.0-debug...
```
