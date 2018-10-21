From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba4: 4.7.9 -> 4.7.10
Date: Sun, 21 Oct 2018 21:03:50 +0000
Message-ID: <48787.c431703778@nixpkgs.nixlore.dev>
In-Reply-To: <48787@nixpkgs.nixlore.dev>
References: <48787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48787#issuecomment-431703778
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48787&attempt_id=7f519021-d6d3-4ed2-b443-9573ce858c69)

Attempted: samba, sambaFull

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/rng5iydplswry9z1nqn1xr74j5z0c1a9-samba-4.7.10-dev
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rng5iydplswry9z1nqn1xr74j5z0c1a9-samba-4.7.10-dev/lib
patching script interpreter paths in /nix/store/rng5iydplswry9z1nqn1xr74j5z0c1a9-samba-4.7.10-dev
checking for references to /build in /nix/store/rng5iydplswry9z1nqn1xr74j5z0c1a9-samba-4.7.10-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/gbdzdgblr6ydh5kyal9wsc1bzs5r2bh0-samba-4.7.10-man
gzipping man pages under /nix/store/gbdzdgblr6ydh5kyal9wsc1bzs5r2bh0-samba-4.7.10-man/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/gbdzdgblr6ydh5kyal9wsc1bzs5r2bh0-samba-4.7.10-man
checking for references to /build in /nix/store/gbdzdgblr6ydh5kyal9wsc1bzs5r2bh0-samba-4.7.10-man...
```
