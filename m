From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythia: 8.226 -> 8.235, enable lhapdf6 plugin
Date: Thu, 26 Apr 2018 22:48:05 +0000
Message-ID: <39577.c384812111@nixpkgs.nixlore.dev>
In-Reply-To: <39577@nixpkgs.nixlore.dev>
References: <39577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39577#issuecomment-384812111
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39577&attempt_id=8f2f7d17-371c-4452-af1c-1c8b58f3d6d5)

Attempted: pythia, sacrifice

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sli9gkvxnd7wq3052hd0wjppyhdnzwvr-sacrifice-1.0.0
shrinking /nix/store/sli9gkvxnd7wq3052hd0wjppyhdnzwvr-sacrifice-1.0.0/lib/SacrificePlugin.so.0.0.0
shrinking /nix/store/sli9gkvxnd7wq3052hd0wjppyhdnzwvr-sacrifice-1.0.0/bin/.run-pythia-wrapped
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sli9gkvxnd7wq3052hd0wjppyhdnzwvr-sacrifice-1.0.0/lib  /nix/store/sli9gkvxnd7wq3052hd0wjppyhdnzwvr-sacrifice-1.0.0/bin
patching script interpreter paths in /nix/store/sli9gkvxnd7wq3052hd0wjppyhdnzwvr-sacrifice-1.0.0
checking for references to /build in /nix/store/sli9gkvxnd7wq3052hd0wjppyhdnzwvr-sacrifice-1.0.0...
/nix/store/lz0j8ykjazr5ains8sgwmljqln3v06sy-pythia-8.235
/nix/store/sli9gkvxnd7wq3052hd0wjppyhdnzwvr-sacrifice-1.0.0
```
