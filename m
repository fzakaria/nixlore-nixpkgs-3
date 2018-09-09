From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano: 2.9.8 -> 3.0
Date: Sun, 09 Sep 2018 21:29:44 +0000
Message-ID: <46444.c419746327@nixpkgs.nixlore.dev>
In-Reply-To: <46444@nixpkgs.nixlore.dev>
References: <46444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46444#issuecomment-419746327
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46444&attempt_id=27962ed7-29b0-4099-b834-e6bdaa94b929)

Attempted: nano

Partial log (click to expand)
```
shrinking /nix/store/qzxyx2ppkincbjd02ii8dsdzzhr62avl-nano-3.0/bin/nano
gzipping man pages under /nix/store/qzxyx2ppkincbjd02ii8dsdzzhr62avl-nano-3.0/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qzxyx2ppkincbjd02ii8dsdzzhr62avl-nano-3.0/bin
patching script interpreter paths in /nix/store/qzxyx2ppkincbjd02ii8dsdzzhr62avl-nano-3.0
checking for references to /build in /nix/store/qzxyx2ppkincbjd02ii8dsdzzhr62avl-nano-3.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/16hlgzgk2bwhy2h1s2i3kcd7ilf9pgdq-nano-3.0-info
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/16hlgzgk2bwhy2h1s2i3kcd7ilf9pgdq-nano-3.0-info
checking for references to /build in /nix/store/16hlgzgk2bwhy2h1s2i3kcd7ilf9pgdq-nano-3.0-info...
```
