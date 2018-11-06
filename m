From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sqlite: 3.24.0 -> 3.25.3
Date: Tue, 06 Nov 2018 05:16:52 +0000
Message-ID: <46852.c436133763@nixpkgs.nixlore.dev>
In-Reply-To: <46852@nixpkgs.nixlore.dev>
References: <46852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46852#issuecomment-436133763
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46852&attempt_id=0aa1ce17-e82d-4d1a-9bed-17117f74fe0b)

Attempted: sqlite

Partial log (click to expand)
```
strip is /nix/store/rk3p99jbj4idl3dkkg1rxja5gz0qgs98-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/sigf2b6l67kvlcc2ragqpyg1mrwcrh4d-sqlite-3.25.3-bin/bin
patching script interpreter paths in /nix/store/sigf2b6l67kvlcc2ragqpyg1mrwcrh4d-sqlite-3.25.3-bin
strip is /nix/store/rk3p99jbj4idl3dkkg1rxja5gz0qgs98-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/x6gkmn2ishblrg07z1inisyydan8pp43-sqlite-3.25.3-dev/lib
patching script interpreter paths in /nix/store/x6gkmn2ishblrg07z1inisyydan8pp43-sqlite-3.25.3-dev
strip is /nix/store/rk3p99jbj4idl3dkkg1rxja5gz0qgs98-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/b6pqpzddqjvpggwjdk7368qr7ydw1sdl-sqlite-3.25.3/lib
patching script interpreter paths in /nix/store/b6pqpzddqjvpggwjdk7368qr7ydw1sdl-sqlite-3.25.3
/nix/store/sigf2b6l67kvlcc2ragqpyg1mrwcrh4d-sqlite-3.25.3-bin
```
