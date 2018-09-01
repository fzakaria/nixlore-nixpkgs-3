From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opam: 1.2.2 -> 2.0.0
Date: Sat, 01 Sep 2018 03:57:38 +0000
Message-ID: <45806.c417830618@nixpkgs.nixlore.dev>
In-Reply-To: <45806@nixpkgs.nixlore.dev>
References: <45806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45806#issuecomment-417830618
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45806&attempt_id=30bae365-dd92-4878-87b0-910337a057cc)

Attempted: opam

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/rxpv16ms499sbsd90xqn7qskwrzbi2xy-opam-2.0.0/doc to /nix/store/rxpv16ms499sbsd90xqn7qskwrzbi2xy-opam-2.0.0/share/doc
gzipping man pages under /nix/store/rxpv16ms499sbsd90xqn7qskwrzbi2xy-opam-2.0.0/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/rxpv16ms499sbsd90xqn7qskwrzbi2xy-opam-2.0.0/lib  /nix/store/rxpv16ms499sbsd90xqn7qskwrzbi2xy-opam-2.0.0/bin
patching script interpreter paths in /nix/store/rxpv16ms499sbsd90xqn7qskwrzbi2xy-opam-2.0.0
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/lab1m8pr421z285i8ic4v9kgr5jfwa0m-opam-2.0.0-installer/lib  /nix/store/lab1m8pr421z285i8ic4v9kgr5jfwa0m-opam-2.0.0-installer/bin
patching script interpreter paths in /nix/store/lab1m8pr421z285i8ic4v9kgr5jfwa0m-opam-2.0.0-installer
/nix/store/rxpv16ms499sbsd90xqn7qskwrzbi2xy-opam-2.0.0
```
