From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duplicity: 0.7.18.1 -> 0.7.18.2
Date: Sat, 10 Nov 2018 07:37:40 +0000
Message-ID: <50138.c437565290@nixpkgs.nixlore.dev>
In-Reply-To: <50138@nixpkgs.nixlore.dev>
References: <50138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50138#issuecomment-437565290
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50138&attempt_id=dede8db2-26f3-4949-b993-929c8b2739e6)

Attempted: duplicity

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/w4zag1fi5ndg0r7kj3gx42jm25pdy2dj-duplicity-0.7.18.2
shrinking /nix/store/w4zag1fi5ndg0r7kj3gx42jm25pdy2dj-duplicity-0.7.18.2/lib/python2.7/site-packages/duplicity/_librsync.so
gzipping man pages under /nix/store/w4zag1fi5ndg0r7kj3gx42jm25pdy2dj-duplicity-0.7.18.2/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w4zag1fi5ndg0r7kj3gx42jm25pdy2dj-duplicity-0.7.18.2/lib  /nix/store/w4zag1fi5ndg0r7kj3gx42jm25pdy2dj-duplicity-0.7.18.2/bin
patching script interpreter paths in /nix/store/w4zag1fi5ndg0r7kj3gx42jm25pdy2dj-duplicity-0.7.18.2
checking for references to /build in /nix/store/w4zag1fi5ndg0r7kj3gx42jm25pdy2dj-duplicity-0.7.18.2...
wrapping `/nix/store/w4zag1fi5ndg0r7kj3gx42jm25pdy2dj-duplicity-0.7.18.2/bin/..duplicity-wrapped-wrapped'...
wrapping `/nix/store/w4zag1fi5ndg0r7kj3gx42jm25pdy2dj-duplicity-0.7.18.2/bin/.rdiffdir-wrapped'...
```
