From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] direnv: make cross-compile on windows
Date: Thu, 22 Nov 2018 21:45:52 +0000
Message-ID: <50928.c441124261@nixpkgs.nixlore.dev>
In-Reply-To: <50928@nixpkgs.nixlore.dev>
References: <50928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50928#issuecomment-441124261
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50928&attempt_id=75c6bf64-4636-4ba0-a7d2-fb7f8eccf2a2)

Attempted: direnv, go_1_11

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/q5lfnw5lzcb5l6qzgxfi69n3azk9x7g4-direnv-2.18.1-bin/bin
patching script interpreter paths in /nix/store/q5lfnw5lzcb5l6qzgxfi69n3azk9x7g4-direnv-2.18.1-bin
checking for references to /build/ in /nix/store/q5lfnw5lzcb5l6qzgxfi69n3azk9x7g4-direnv-2.18.1-bin...
cannot find section .dynamic
shrinking RPATHs of ELF executables and libraries in /nix/store/0chyvxllsmw0jgzi7l184nmc9ypdv34y-direnv-2.18.1
strip is /nix/store/yyx28sl7a9n4xs9f82v0llpvrmryanan-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/0chyvxllsmw0jgzi7l184nmc9ypdv34y-direnv-2.18.1
checking for references to /build/ in /nix/store/0chyvxllsmw0jgzi7l184nmc9ypdv34y-direnv-2.18.1...
/nix/store/q5lfnw5lzcb5l6qzgxfi69n3azk9x7g4-direnv-2.18.1-bin
/nix/store/plicr05pvfjwijnl8rzjx9p5h6ldb4ps-go-1.11.2
```
