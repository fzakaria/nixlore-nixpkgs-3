From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdbm: 1.17 -> 1.18
Date: Fri, 07 Sep 2018 08:21:43 +0000
Message-ID: <46285.c419362172@nixpkgs.nixlore.dev>
In-Reply-To: <46285@nixpkgs.nixlore.dev>
References: <46285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46285#issuecomment-419362172
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46285&attempt_id=cd8c8f40-c295-4433-a953-87462dcea69b)

Attempted: gdbm

Partial log (click to expand)
```
shrinking /nix/store/aiqbqzq29nirl7phj3q8kp4dapn2gx1b-gdbm-1.18/bin/gdbm_load
shrinking /nix/store/aiqbqzq29nirl7phj3q8kp4dapn2gx1b-gdbm-1.18/bin/gdbmtool
shrinking /nix/store/aiqbqzq29nirl7phj3q8kp4dapn2gx1b-gdbm-1.18/lib/libgdbm_compat.so.4.0.0
shrinking /nix/store/aiqbqzq29nirl7phj3q8kp4dapn2gx1b-gdbm-1.18/lib/libgdbm.so.6.0.0
gzipping man pages under /nix/store/aiqbqzq29nirl7phj3q8kp4dapn2gx1b-gdbm-1.18/share/man/
strip is /nix/store/61y59vmb9wy49kkm5pjzqgsihc05366g-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/aiqbqzq29nirl7phj3q8kp4dapn2gx1b-gdbm-1.18/lib  /nix/store/aiqbqzq29nirl7phj3q8kp4dapn2gx1b-gdbm-1.18/bin
patching script interpreter paths in /nix/store/aiqbqzq29nirl7phj3q8kp4dapn2gx1b-gdbm-1.18
checking for references to /build in /nix/store/aiqbqzq29nirl7phj3q8kp4dapn2gx1b-gdbm-1.18...
/nix/store/aiqbqzq29nirl7phj3q8kp4dapn2gx1b-gdbm-1.18
```
