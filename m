From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gede: 2.0.4 -> 2.6.1, fix ctags dependency
Date: Thu, 19 Apr 2018 18:18:02 +0000
Message-ID: <39166.c382832599@nixpkgs.nixlore.dev>
In-Reply-To: <39166@nixpkgs.nixlore.dev>
References: <39166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39166#issuecomment-382832599
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39166&attempt_id=7418bd38-1f76-4c44-9d37-bfdca2a9401b)

Attempted: gede

Partial log (click to expand)
```
Start it by running gede
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jm8fzzng7pmxlnhg2i99g7b3j5cff716-gede-2.6.1
shrinking /nix/store/jm8fzzng7pmxlnhg2i99g7b3j5cff716-gede-2.6.1/bin/.gede-wrapped
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jm8fzzng7pmxlnhg2i99g7b3j5cff716-gede-2.6.1/bin
patching script interpreter paths in /nix/store/jm8fzzng7pmxlnhg2i99g7b3j5cff716-gede-2.6.1
checking for references to /build in /nix/store/jm8fzzng7pmxlnhg2i99g7b3j5cff716-gede-2.6.1...
/nix/store/jm8fzzng7pmxlnhg2i99g7b3j5cff716-gede-2.6.1
```
