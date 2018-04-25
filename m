From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sacrifice: fix runtime on darwin
Date: Wed, 25 Apr 2018 19:19:28 +0000
Message-ID: <39503.c384403701@nixpkgs.nixlore.dev>
In-Reply-To: <39503@nixpkgs.nixlore.dev>
References: <39503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39503#issuecomment-384403701
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39503&attempt_id=dd0d778d-3aa2-4bb5-b89e-c4f320132d5f)

Attempted: sacrifice

Partial log (click to expand)
```
make[1]: Leaving directory '/build/Sacrifice-1.0.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/iiq8cdz07rvlqngl9bm7nrv1giisgpxi-sacrifice-1.0.0
shrinking /nix/store/iiq8cdz07rvlqngl9bm7nrv1giisgpxi-sacrifice-1.0.0/lib/SacrificePlugin.so.0.0.0
shrinking /nix/store/iiq8cdz07rvlqngl9bm7nrv1giisgpxi-sacrifice-1.0.0/bin/run-pythia
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/iiq8cdz07rvlqngl9bm7nrv1giisgpxi-sacrifice-1.0.0/lib  /nix/store/iiq8cdz07rvlqngl9bm7nrv1giisgpxi-sacrifice-1.0.0/bin
patching script interpreter paths in /nix/store/iiq8cdz07rvlqngl9bm7nrv1giisgpxi-sacrifice-1.0.0
checking for references to /build in /nix/store/iiq8cdz07rvlqngl9bm7nrv1giisgpxi-sacrifice-1.0.0...
/nix/store/iiq8cdz07rvlqngl9bm7nrv1giisgpxi-sacrifice-1.0.0
```
