From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] morph: init at 1.1.0
Date: Sun, 18 Nov 2018 22:04:19 +0000
Message-ID: <50630.c439729904@nixpkgs.nixlore.dev>
In-Reply-To: <50630@nixpkgs.nixlore.dev>
References: <50630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50630#issuecomment-439729904
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50630&attempt_id=f90b8657-3a49-40d2-bd87-df6228857cef)

Attempted: morph

Partial log (click to expand)
```
shrinking /nix/store/cid6cw374a5ag2swq7gg84k07k7hxwk1-morph-1.1.0-bin/bin/morph
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cid6cw374a5ag2swq7gg84k07k7hxwk1-morph-1.1.0-bin/bin
patching script interpreter paths in /nix/store/cid6cw374a5ag2swq7gg84k07k7hxwk1-morph-1.1.0-bin
checking for references to /build in /nix/store/cid6cw374a5ag2swq7gg84k07k7hxwk1-morph-1.1.0-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/5vm3c9i79x4frj1lpngykn760qmhvp6h-morph-1.1.0-lib
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/5vm3c9i79x4frj1lpngykn760qmhvp6h-morph-1.1.0-lib
checking for references to /build in /nix/store/5vm3c9i79x4frj1lpngykn760qmhvp6h-morph-1.1.0-lib...
/nix/store/ybpfmmyrrh7vkyhzdkb7bd33fwxhd472-morph-1.1.0
```
