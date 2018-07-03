From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zstd: 1.3.4 -> 1.3.5
Date: Tue, 03 Jul 2018 14:29:19 +0000
Message-ID: <42913.c402177521@nixpkgs.nixlore.dev>
In-Reply-To: <42913@nixpkgs.nixlore.dev>
References: <42913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42913#issuecomment-402177521
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42913&attempt_id=ba5ba7c8-159d-4aeb-b303-589e4be925fb)

Attempted: zstd

Partial log (click to expand)
```
shrinking /nix/store/mqycyp5dkhcim84pq99kfqqf8s9k6bhp-zstd-1.3.5/lib/libzstd.so.1.3.5
shrinking /nix/store/mqycyp5dkhcim84pq99kfqqf8s9k6bhp-zstd-1.3.5/bin/zstd
gzipping man pages under /nix/store/mqycyp5dkhcim84pq99kfqqf8s9k6bhp-zstd-1.3.5/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mqycyp5dkhcim84pq99kfqqf8s9k6bhp-zstd-1.3.5/lib  /nix/store/mqycyp5dkhcim84pq99kfqqf8s9k6bhp-zstd-1.3.5/bin
patching script interpreter paths in /nix/store/mqycyp5dkhcim84pq99kfqqf8s9k6bhp-zstd-1.3.5
/nix/store/mqycyp5dkhcim84pq99kfqqf8s9k6bhp-zstd-1.3.5/bin/zstdless: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/mqycyp5dkhcim84pq99kfqqf8s9k6bhp-zstd-1.3.5/bin/zstdgrep: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/mqycyp5dkhcim84pq99kfqqf8s9k6bhp-zstd-1.3.5...
/nix/store/mqycyp5dkhcim84pq99kfqqf8s9k6bhp-zstd-1.3.5
```
